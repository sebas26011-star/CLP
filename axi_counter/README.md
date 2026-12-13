# Contador programable AXI4-Lite para Arty Z7-10

Este directorio contiene la evolución del contador UART a un periférico AXI4-Lite integrado con el Zynq-7000 de la placa Digilent Arty Z7-10. El procesador ARM Cortex-A9 configura y consulta el contador mediante registros mapeados en memoria. La consola UART del Zynq recibe comandos desde una terminal y la aplicación de software los traduce en escrituras AXI.

## Estado del proyecto

### Implementado en el PL

- El RTL `counter_axi_lite` implementa un esclavo AXI4-Lite de datos de 32 bits y un contador ascendente/descendente de 8 bits.
- La IP fue empaquetada y agregada al catálogo local de Vivado.
- El Block Design `system_bd` integra el ZYNQ7 Processing System, el AXI Interconnect, la IP, el bloque de reset y un ILA.
- La interfaz AXI del periférico está asignada a la dirección base `0x43C00000`.
- Síntesis e implementación terminaron sin errores ni *critical warnings*. El bitstream se generó y programó en la Arty Z7-10 remota; también se generó el archivo de probes del ILA.

### Aplicación de software y validación pendiente

- La aplicación bare-metal `counter_axi_app` se creó en Xilinx SDK 2018.3. La versión inicial compiló.
- `main.c` ahora contiene un intérprete de comandos para UART: `U`, `D`, `S`, `P`, `R` y `?`. **Esta versión actualizada debe recompilarse** antes de probarla.
- Aún no se ha confirmado la ejecución de la aplicación en la placa ni una captura del ILA. SDK 2018.3 no encuentra el target APU y reporta `DAP (APB AP transaction error, DAP status 0x30000021)`. También aparece un aviso porque el `hw_server` remoto es versión 2025.2.
- Para validar el software, hace falta recuperar el acceso al ARM/DAP, recompilar y ejecutar la aplicación y comprobar los comandos y señales de depuración.

## Estructura relevante

| Ruta | Contenido |
|---|---|
| `rtl/counter_axi_lite.vhd` | Fuente RTL principal del periférico AXI4-Lite. |
| `ip_repo/component.xml` | Descripción IP-XACT de la IP empaquetada. |
| `ip_repo/xgui/` | Configuración de la GUI de personalización de la IP. |
| `vivado_counter_axi/contador_axi.xpr` | Proyecto Vivado de la integración completa. |
| `vivado_counter_axi/contador_axi.srcs/sources_1/bd/system_bd/system_bd.bd` | Block Design del sistema Zynq. |
| `vivado_counter_axi/contador_axi.runs/impl_1/system_bd_wrapper.bit` | Bitstream generado para el diseño integrado. |
| `vivado_counter_axi/contador_axi.runs/impl_1/system_bd_wrapper.ltx` | Archivo de probes asociado al ILA del bitstream. |
| `vivado_counter_axi/contador_axi.runs/impl_1/system_bd_wrapper_utilization_placed.rpt` | Informe de recursos de la implementación colocada. |
| `vivado_counter_axi/contador_axi.sdk/counter_axi_app/src/main.c` | Aplicación C bare-metal para control y consulta del contador. |
| `create_project.tcl` | Script del proyecto aislado inicial para trabajar con el RTL del periférico. No crea por sí solo el Block Design integrado. |

## Arquitectura del sistema

```mermaid
flowchart LR
    TERM[Terminal serial<br/>minicom, 115200 baudios] <--> UART[UART0 del Zynq PS]
    UART <--> APP[Aplicación C<br/>ARM Cortex-A9]
    APP --> GP[M_AXI_GP0<br/>maestro AXI]
    GP --> IC[AXI Interconnect]
    IC -->|M00_AXI a s_axi| IP[counter_axi_lite<br/>esclavo AXI4-Lite]
    IP --> CNT[Contador de 8 bits<br/>y divisor PERIOD]
    IP -. debug_count, enable,<br/>up y tick .-> ILA[ILA]
    PSCLK[FCLK_CLK0<br/>100 MHz] --> GP
    PSCLK --> IC
    PSCLK --> IP
    PSCLK --> ILA
    RESET[FCLK_RESET0_N] --> RST[Processor System Reset]
    RST --> IC
    RST --> IP
```

El terminal se comunica con la UART del **Processing System**. El ARM interpreta la tecla recibida y accede al periférico por `M_AXI_GP0` → AXI Interconnect → `s_axi`. Por tanto, la UART es el canal de entrada/salida de la aplicación; AXI4-Lite es el canal entre el procesador y el contador dentro del PL.

### Señales de reloj y reset

- `processing_system7_0/FCLK_CLK0` está configurado a 100 MHz y se conecta al maestro AXI del PS, al AXI Interconnect, a `counter_axi_lite_0/s_axi_aclk` y al reloj de muestreo del ILA.
- `FCLK_RESET0_N` entra al bloque `rst_ps7_0_100M`. Su salida `peripheral_aresetn`, activa en bajo, se conecta al interconnect y al periférico.
- DDR y FIXED_IO del PS se exponen a los puertos externos del Block Design para la placa.

### Vista funcional de la IP

```mermaid
flowchart LR
    AXI[Canales AXI4-Lite<br/>AW, W, B, AR, R] --> DEC[Control de transacciones<br/>y decodificación de offsets]
    DEC <--> REG[Registros CONTROL,<br/>COUNT, PERIOD, STATUS, ID]
    REG --> TICK[Divisor de periodo<br/>y generador de tick]
    TICK --> COUNT[Contador de 8 bits<br/>ascendente o descendente]
    COUNT --> REG
    REG -. señales internas .-> DEBUG[debug_count<br/>debug_enable<br/>debug_up<br/>debug_tick]
```

La dirección de conteo es modular: al incrementar desde 255 vuelve a 0 y al decrementar desde 0 pasa a 255. El pulso `tick` dura un ciclo de reloj. Las escrituras AXI usan `WSTRB` para habilitar bytes; las respuestas `BRESP` y `RRESP` son `OKAY`.

## Mapa de registros

Direcciones por byte, relativas a la base `0x43C00000`. Cada registro tiene 32 bits; el valor del contador ocupa `[7:0]`.

| Offset | Registro | Acceso | Definición |
|---:|---|:---:|---|
| `0x00` | `CONTROL` | R/W | Bit 0: `ENABLE`; bit 1: `UP` (1 = ascendente, 0 = descendente); escribir 1 en bit 2 genera un pulso de reset del contador y el divisor. |
| `0x04` | `COUNT` | R/W | Lectura del contador en `[7:0]`. Una escritura carga un valor inicial y reinicia el divisor. |
| `0x08` | `PERIOD` | R/W | Ciclos entre ticks. No se acepta cero. Valor genérico de reset RTL: 125 000 000 ciclos. |
| `0x0C` | `STATUS` | R | Bit 0 refleja `ENABLE`; bit 1 refleja dirección; bit 2 refleja el pulso `tick`. |
| `0x10` | `ID` | R | Constante `0x434E5401` (identificador “CNT”, versión 1). |

La aplicación escribe `PERIOD = 100000000`, equivalente a un segundo con `FCLK_CLK0 = 100 MHz`.

## Aplicación C y comandos UART

Archivo de la aplicación: `vivado_counter_axi/contador_axi.sdk/counter_axi_app/src/main.c`.

La aplicación usa `Xil_Out32` y `Xil_In32` para escribir y leer los registros AXI. Al iniciar, consulta e imprime el ID, configura el periodo a un segundo, reinicia el contador y comienza en sentido ascendente. En el bucle principal lee la UART de forma no bloqueante, consulta `COUNT` y `STATUS` e imprime ambos valores cada 250 ms.

| Tecla | Acción |
|:---:|---|
| `U` | Selecciona sentido ascendente y conserva el estado marcha/pausa. |
| `D` | Selecciona sentido descendente y conserva el estado marcha/pausa. |
| `S` | Inicia o reanuda el conteo. |
| `P` | Pausa el conteo. |
| `R` | Reinicia el contador y lo deja pausado. |
| `?` | Muestra la ayuda. |

Se aceptan letras minúsculas y mayúsculas; basta con enviar una tecla, sin pulsar Enter. La velocidad configurada para la consola serial es 115200 baudios. El nombre de dispositivo, por ejemplo `/dev/ttyUSB7`, depende de la asignación del servidor remoto.

## Depuración con ILA

El diseño actual incluye ILA para observar señales internas sin usar LEDs, botones ni GPIO de usuario. No hay un IP VIO conectado en el Block Design AXI actual.

| Probe | Ancho | Señal | Uso |
|---|---:|---|---|
| `probe0` | 8 | `debug_count` | Valor completo del contador. |
| `probe1` | 1 | `debug_enable` | Estado de habilitación. |
| `probe2` | 1 | `debug_up` | Sentido de conteo. |
| `probe3` | 1 | `debug_tick` | Pulso de actualización. |

El reloj del ILA es `FCLK_CLK0`. El archivo `system_bd_wrapper.ltx` describe los probes que corresponden al bitstream. La captura de una secuencia UART todavía está pendiente porque el target ARM no se pudo depurar a través de la conexión remota.

## Uso de recursos FPGA

Cifras extraídas de `system_bd_wrapper_utilization_placed.rpt`, generado por Vivado 2018.3 para el XC7Z010 (`7z010clg400-1`) en estado **Fully Placed**. El reporte corresponde al sistema implementado completo, incluyendo el ILA y los recursos de debug, no solamente al contador.

| Recurso | Usados | Disponibles | Utilización |
|---|---:|---:|---:|
| Slice LUTs | 1 805 | 17 600 | 10,26 % |
| └ LUT como lógica | 1 639 | 17 600 | 9,31 % |
| └ LUT como memoria | 166 | 6 000 | 2,77 % |
| Slice Registers | 2 526 | 35 200 | 7,18 % |
| Slices | 823 | 4 400 | 18,70 % |
| Block RAM Tile | 0,5 | 60 | 0,83 % |
| └ RAMB18E1 | 1 | 120 | 0,83 % |
| DSP | 0 | 80 | 0 % |
| BUFGCTRL | 2 | 32 | 6,25 % |
| Bonded IOB de usuario PL | 0 | 100 | 0 % |

El informe también presenta 130/130 `Bonded IOPADs` fijos asociados al sistema del dispositivo; no son 130 pines de usuario del PL ocupados por este periférico. El proyecto no usa I/O de usuario para operar el contador.

## Crear o abrir el proyecto

El proyecto completo que integra el Zynq está en:

```text
axi_counter/vivado_counter_axi/contador_axi.xpr
```

En esta estación, Vivado 2018.3 está instalado en un disco externo. Si la ruta es la misma, se puede cargar el entorno y abrir el proyecto con:

```bash
source /media/sebastian/vivadoUSB/Vivado/2018.3/settings64.sh
vivado /home/sebastian/Documentos/especializacion_embebidos/CLP/CLP/axi_counter/vivado_counter_axi/contador_axi.xpr
```

En otra máquina, ajustar las rutas al lugar donde esté instalado Vivado y clonado el repositorio. `axi_counter/create_project.tcl` sirve para el proyecto aislado inicial del periférico, no para recrear por sí solo el Block Design integrado.

## Flujo para ejecutar y validar

1. Abrir `contador_axi.xpr` en Vivado y revisar `system_bd` y el mapa de direcciones.
2. Para regenerar el hardware, ejecutar síntesis e implementación y generar el bitstream. Exportar el hardware para SDK si se actualiza el diseño.
3. Abrir Xilinx SDK 2018.3 con el workspace `contador_axi.sdk` y compilar `counter_axi_app` para actualizar el ELF con los comandos UART.
4. Conectar al hardware remoto usando el flujo aprobado por el laboratorio; no reiniciar el `hw_server` compartido.
5. Cargar el bitstream y ejecutar la aplicación bare-metal. Abrir la consola serial asignada a la placa a 115200 baudios.
6. Enviar `U`, `D`, `S`, `P` y `R`; contrastar la salida serial con `COUNT`/`STATUS` y capturar `debug_count`, `debug_enable`, `debug_up` y `debug_tick` en el ILA.

### Bloqueo conocido de depuración remota

La última sesión usó SDK 2018.3 contra un `hw_server` remoto 2025.2. SDK mostró el aviso de diferencia de versiones y luego el error `DAP (APB AP transaction error, DAP status 0x30000021)`, sin encontrar el target `APU*`. El FPGA PL se mostró programado, pero el ARM no pudo seleccionarse para cargar el ELF. Se debe coordinar con el laboratorio una conexión compatible y acceso funcional al ARM/DAP antes de afirmar que los comandos fueron validados en hardware.

---

**Estado:** integración PL implementada y bitstream generado/programado; aplicación interactiva UART incorporada al código fuente, pendiente de recompilación y prueba sobre la placa remota.
