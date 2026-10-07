# Análisis del contador UART y su integración con VIO

Este documento describe el diseño VHDL del repositorio y cómo inspeccionarlo/controlarlo desde Vivado. También explica la variante nueva con inyección de comandos UART desde Hardware Manager. Se basa en `src/uart_rx.vhd`, `src/uart_tx.vhd`, `src/counter_uart_top.vhd`, los dos wrappers VIO y los proyectos Vivado guardados.

## 1. Vista general

El sistema tiene dos formas de control:

1. **UART física:** un adaptador USB-UART externo recibe comandos ASCII y el receptor VHDL los entrega al decodificador.
2. **VIO de Vivado:** permite enviar caracteres UART internamente, controlar marcha/sentido y observar datos internos desde Hardware Manager.

El contador y sus temporizadores funcionan con el mismo reloj de 125 MHz. El contador es de 8 bits y se actualiza una vez por segundo cuando está habilitado. Los cuatro LED muestran únicamente sus cuatro bits menos significativos.

```text
VIO probe_out2 (byte) -> inyector UART 8N1 --+
VIO probe_out1 (pulso) -----------------------+-> selector -> uart_rx -> decodificador -> contador -> LED
Adaptador UART externo -----------------------/                    ^                    ^
                                                      VIO run/direccion ----------------+
VIO probe_in <- rx_data, rx_valid, busy, count, count_ticks
uart_rx -> uart_tx (eco) -> pin TX
```

## 2. Qué hace cada archivo

| Archivo | Función |
|---|---|
| `src/uart_rx.vhd` | Convierte la línea serial en un byte paralelo y genera un pulso `data_valid`. |
| `src/uart_tx.vhd` | Envía por la línea TX el byte que recibió, como eco. |
| `src/counter_uart_top.vhd` | Integra UART y contador; interpreta comandos y actualiza estado. También expone señales para el VIO. |
| `src/counter_uart_top_VIO.vhd` | Wrapper VIO original; instancia el IP `vio_tp_uart` del proyecto existente. |
| `src/counter_uart_top_VIO_UART.vhd` | Variante nueva: integra un inyector UART e instancia `counter_uart_VIO` con seis entradas y cinco salidas. Esta es la variante descrita en las secciones siguientes. |
| `vivado_project/contador_uart_arty_z7_10.srcs/sources_1/ip/vio_tp_uart/vio_tp_uart.xci` | IP del wrapper VIO original: cinco probes de entrada y tres de salida. |
| `vivado_prjct_2/vivado_prjct_2.srcs/sources_1/ip/counter_uart_VIO/counter_uart_VIO.xci` | IP VIO con seis entradas y cinco salidas, usado por la variante nueva. |
| `constraints/arty_z7_10.xdc` | Asigna reloj, reset, LED y UART a pines de la Arty Z7-10. |
| `src/tb_counter_uart_top.vhd` | Prueba funcional UART/comandos del top sin VIO. |
| `create_project.tcl` | Crea un proyecto limpio que actualmente selecciona `counter_uart_top` como top. |

## 3. Flujo de recepción UART

La UART está configurada por defecto para 9 600 baudios, 8 bits de datos, sin paridad y un bit de parada (8N1). En `uart_rx`:

1. `rx_meta` y `rx_sync` forman un sincronizador de dos flip-flops para reducir el riesgo de metastabilidad al muestrear una entrada asíncrona.
2. En reposo la línea UART está en alto. Una bajada detectada inicia la recepción.
3. La máquina de estados espera medio período de bit y vuelve a comprobar que la línea siga baja: valida el bit de inicio cerca de su centro.
4. Muestrea ocho bits, empezando por el menos significativo (LSB primero), con `BIT_TICKS = CLK_FREQ_HZ / BAUD_RATE` ciclos por bit.
5. Comprueba que el bit de parada esté alto. Si es así, copia el byte a `data` y pone `data_valid` en alto durante un ciclo de reloj.

Con el reloj de 125 MHz y 9 600 baudios, la división entera da 13 020 ciclos por bit, aproximadamente 9 600 baudios. `data_valid` es un pulso de un ciclo; `data` conserva el último byte hasta que se reciba uno nuevo o ocurra el reset.

## 4. Comandos y estado del contador

El proceso síncrono de `counter_uart_top` procesa `rx_valid` y compara `rx_data` con códigos ASCII:

| Tecla | ASCII hexadecimal | Efecto en la lógica UART |
|---|---:|---|
| `U` | `0x55` | Pone `ascending` en 1. |
| `D` | `0x44` | Pone `ascending` en 0. |
| `S` | `0x53` | Pone `run` en 1 (inicia/reanuda). |
| `P` | `0x50` | Pone `run` en 0 (pausa). |
| `R` | `0x52` | Borra `count` y pausa (`run = 0`). También reinicia el divisor de conteo. |

El reset externo `rst = '1'` también deja `run = 0`, selecciona ascendente, borra contador y divisor. El contador usa `unsigned(7 downto 0)`, así que el incremento/decremento es circular: después de 255 sigue 0, y antes de 0 aparece 255.

### Temporización del conteo

`COUNT_PERIOD_TICKS = CLK_FREQ_HZ / COUNT_HZ`. Con los valores por defecto son 125 000 000 ciclos, que equivalen a un segundo a 125 MHz. `count_ticks` avanza cada ciclo hasta ese límite y luego se reinicia a cero. En ese instante se actualiza el contador si el control de marcha está activo.

El comando `R` tiene prioridad sobre el pulso de conteo: limpia contador y divisor en ese ciclo. La asignación de LED es `count(3 downto 0)`, no el byte completo. Por eso los LED repiten su patrón cada 16 cuentas; el probe del VIO `count` sí permite ver los ocho bits.

## 5. Cómo interactúa el VIO con el contador

El VIO (Virtual Input/Output) es un IP de depuración insertado en el diseño sintetizado. Mediante JTAG, Vivado permite observar sus probes de entrada y modificar sus probes de salida desde Hardware Manager. No es un bloque que reciba directamente bytes por UART, ni sustituye `uart_rx`/`uart_tx`.

La variante nueva instancia internamente el IP `counter_uart_VIO` con este mapeo:

| Probe del VIO | Señal conectada | Ancho | Uso |
|---|---|---:|---|
| `probe_out0` | `vio_uart_select` | 1 | Selecciona fuente de RX: 0 = pin UART externo, 1 = inyector interno. |
| `probe_out1` | `vio_tx_start` | 1 | Pulso bajo-alto-bajo que dispara el envío del byte elegido. |
| `probe_out2` | `vio_tx_data` | 8 | Byte a transmitir, normalmente código ASCII en hexadecimal. |
| `probe_out3` | `vio_run` | 1 | Entrada de marcha adicional del contador. |
| `probe_out4` | `vio_ascending` | 1 | Entrada adicional para seleccionar sentido ascendente. |
| `probe_in0` | `vio_uart_busy` | 1 | Inyector UART ocupado enviando el byte. |
| `probe_in1` | `vio_rx_data` | 8 | Último byte que decodificó el receptor UART. |
| `probe_in2` | `vio_rx_valid` | 1 | Pulso de dato recibido válido. |
| `probe_in3` | `vio_tx_busy` | 1 | Transmisor de eco hacia el pin TX ocupado. |
| `probe_in4` | `vio_count` | 8 | Contador completo. |
| `probe_in5` | `vio_count_ticks` | 32 | Valor actual del divisor de conteo. |

La lógica efectiva del contador combina los comandos UART con las salidas del VIO:

```vhdl
if (run = '1' or vio_run = '1') then
  if (ascending = '1' and vio_ascending = '1') then
    count <= count + 1;
  else
    count <= count - 1;
  end if;
end if;
```

Esto tiene consecuencias concretas:

- **Marcha:** basta que `run` o `vio_run` sea 1 para permitir el conteo. Por tanto, con `vio_run = 1`, el comando UART `P` no lo pausa: UART pone `run = 0`, pero el OR sigue habilitado por VIO.
- **Sentido:** solo cuenta ascendente si `ascending` y `vio_ascending` son ambos 1. Si cualquiera es 0, cuenta descendente. El valor inicial de `ascending` es 1, pero para iniciar ascendente desde VIO también hay que poner `vio_ascending = 1`.
- **Reset UART `R`:** borra el contador aunque `vio_run` esté activo; en el siguiente pulso de conteo volverá a cambiar si VIO aún mantiene la marcha habilitada.
- Las entradas del VIO se muestrean/sincronizan con el reloj `clk` del diseño según la configuración del IP. Conviene cambiar y observar controles en Hardware Manager con el bitstream correcto cargado.

Por ejemplo, para controlar todo desde VIO se puede poner `vio_ascending = 1` y luego `vio_run = 1`. Para pausar, se pone `vio_run = 0`; si simultáneamente UART dejó `run = 1` mediante `S`, el conteo seguirá activo.

### Inyección de comandos UART desde VIO

La variante `counter_uart_top_VIO_UART` incluye un transmisor UART pequeño que genera una trama 8N1 y la conecta a `rx` del receptor. Para usarlo, se selecciona `vio_uart_select = 1`, se coloca el ASCII deseado en `vio_tx_data` y se aplica un pulso a `vio_tx_start`. El comando pasa por el receptor y el decodificador normales, igual que si viniera del adaptador físico. Al terminar la trama, `vio_uart_busy` vuelve a cero. El inyector ignora pulsos nuevos mientras está ocupado, así que se debe esperar a que `vio_uart_busy = 0` antes de enviar otro byte.

Ejemplos de datos en hexadecimal: `U = 0x55`, `D = 0x44`, `S = 0x53`, `P = 0x50`, `R = 0x52`. El pin físico `rx` se conserva y se usa cuando `vio_uart_select = 0`.

## 6. Cómo se envían los datos

### Desde el computador a la FPGA

El teclado/terminal envía un carácter ASCII como trama UART 8N1. Para la placa documentada se usa adaptador USB-UART TTL de 3,3 V: TX del adaptador a JA1 (`rx`, pin Y18), RX del adaptador a JA2 (`tx`, pin Y19) y tierra común. La UART USB integrada de la Arty Z7-10 está conectada al PS del Zynq y no llega directamente a esta UART VHDL de la PL.

### Eco desde la FPGA

Cuando `rx_valid = 1`, el top pone `tx_start` a 1 por un ciclo si `tx_busy = 0`. El transmisor toma `rx_data`, genera bit de inicio bajo, desplaza ocho bits LSB primero y termina con bit de parada alto. Al volver al estado `idle`, `busy` baja. El eco se intenta para cualquier byte recibido, incluidos caracteres desconocidos; si llega otro byte cuando el TX está ocupado, este código no lo encola y no lo transmite.

El eco no es una respuesta con el valor del contador. El comando `V` mencionado en `trabajo.md` todavía no está implementado en este top.

### Del VIO al diseño y del diseño al VIO

En la variante nueva, `counter_uart_VIO` está instanciado dentro de `counter_uart_top_VIO_UART.vhd`. Sus `probe_out*` conducen señales internas de control y sus `probe_in*` observan señales del receptor, transmisor y contador. Esta comunicación de depuración viaja por la interfaz JTAG de Vivado, no por el pin TX. El carácter seleccionado sí se convierte en una trama UART interna y atraviesa el receptor y decodificador normales.

## 7. Qué versión configura Vivado

Hay una diferencia de configuración que conviene tener presente antes de compilar:

- El proyecto guardado `vivado_project/contador_uart_arty_z7_10.xpr` tiene `counter_uart_top_VIO` como `TopModule`, incluye el wrapper original y el IP `vio_tp_uart.xci`. Este wrapper instancia el VIO, pero no incluye el nuevo transmisor para inyectar comandos.
- El proyecto `vivado_prjct_2/vivado_prjct_2.xpr` incluye el IP `counter_uart_VIO` y el archivo `src/counter_uart_top_VIO_UART.vhd`, seleccionado como top. Esta es la configuración para la nueva inyección.
- El script `create_project.tcl` añade solamente `uart_rx.vhd`, `uart_tx.vhd` y `counter_uart_top.vhd`, y fija `counter_uart_top` como top. Ejecutarlo reconstruye un proyecto **sin** VIO.
- El banco de pruebas instancia `counter_uart_top` sin mapear los puertos VIO opcionales; por sus valores por defecto, prueba el control UART ordinario, no los controles VIO.

La instancia de VHDL usa el nombre y los anchos del IP `counter_uart_VIO`. El proyecto `vivado_prjct_2` ya contiene ese IP y el top nuevo. Si se parte de otro proyecto, hay que añadir el IP con el mismo nombre y configuración, incluir el archivo VHDL y seleccionar `counter_uart_top_VIO_UART` como top. El script `create_project.tcl` todavía crea la variante básica sin VIO.

El reloj conectado al VIO debe ser el reloj de 125 MHz de la placa. La entrada `clk` de la instancia VIO está conectada al mismo `clk` del contador.

## 8. Uso práctico de VIO en Hardware Manager

1. Abre `vivado_prjct_2/vivado_prjct_2.xpr`. Confirma que `counter_uart_top_VIO_UART` sea el top y que el IP `counter_uart_VIO` esté en el proyecto. Después de actualizar el VHDL, ejecuta síntesis, implementación y **Generate Bitstream** para que el bitstream incluya el inyector y el mapeo actuales.
2. Conecta la Arty por USB/JTAG. En Vivado abre **Hardware Manager**, pulsa **Open Target → Auto Connect** y espera a que aparezca el dispositivo FPGA.
3. Pulsa **Program Device** y selecciona el bitstream generado para `counter_uart_top_VIO_UART`. Asocia también el archivo `.ltx` correspondiente si Vivado lo solicita; contiene la descripción de las probes de depuración.
4. En Hardware Manager abre el dashboard de VIO (`Open VIO Dashboard` o la vista de depuración disponible) y actualiza las probes. Deben aparecer seis probes de entrada y cinco de salida. Los cambios en salidas se aplican desde el dashboard con **Commit/Write** según la versión de Vivado.
5. Para que los comandos `U`, `D`, `S`, `P` y `R` gobiernen el contador, deja `probe_out3` (`vio_run`) en `0` y `probe_out4` (`vio_ascending`) en `1`. Así el VIO no fuerza marcha y permite que el sentido seleccionado por UART funcione.
6. Selecciona la entrada UART interna poniendo `probe_out0` (`vio_uart_select`) en `1`. Escribe el valor ASCII en `probe_out2` (`vio_tx_data`): `U=0x55`, `D=0x44`, `S=0x53`, `P=0x50`, `R=0x52`. Usa el modo hexadecimal del dashboard para introducir esos bytes.
7. Verifica que `probe_out1` (`vio_tx_start`) esté en `0`. Ponlo en `1` y aplica el cambio; luego vuelve a `0` y aplica el cambio otra vez. El flanco ascendente dispara el envío de una trama 8N1 a 9 600 baudios. No hace falta conectar un adaptador UART externo para estos comandos.
8. Observa `probe_in0` (`vio_uart_busy`): permanece en `1` mientras se transmite la trama y vuelve a `0` al terminar. Espera ese cero antes de disparar el siguiente comando. `probe_in1` muestra el byte decodificado y `probe_in2` da el pulso de recepción; `probe_in4` muestra el contador completo.
9. Para iniciar el conteo ascendente, envía `U` y luego `S`. Para pausar envía `P`; para borrar y pausar envía `R`. Los LED muestran los cuatro bits bajos; `probe_in4` permite ver los ocho bits.

Si `probe_out3` (`vio_run`) se pone en `1`, el contador queda habilitado aunque se envíe `P`, porque la habilitación es `run OR vio_run`. Si `probe_out4` (`vio_ascending`) se pone en `0`, el contador cuenta hacia abajo aunque UART haya seleccionado ascenso. Para usar directamente los controles VIO, pon `vio_run=1` y el sentido deseado en `vio_ascending`; recuerda que el ascenso también requiere `ascending=1` dentro de la lógica, lo cual se establece enviando `U`.

## 9. Resumen mental del diseño

- El **reloj** avanza UART y divisor.
- El **receptor** transforma bits seriales en `rx_data` y un pulso `rx_valid`.
- El **decodificador** convierte ASCII en estado `run`/`ascending`; `R` borra el contador.
- El **VIO** envía comandos ASCII por el inyector UART interno, observa señales internas y también aporta controles directos de marcha/sentido.
- El **divisor** genera una oportunidad de conteo cada segundo.
- El **contador** sube o baja en esa oportunidad, y sus cuatro bits bajos van a LED.
- El **transmisor** devuelve por eco el byte recibido si está disponible.

La variante nueva instancia el componente `counter_uart_VIO` directamente desde VHDL. El IP debe estar añadido al proyecto y generar sus productos de salida para que Vivado pueda resolver esa instancia al sintetizar. El control se realiza en Hardware Manager por JTAG; el byte seleccionado por VIO se serializa dentro de la FPGA y se entrega al RX interno.
