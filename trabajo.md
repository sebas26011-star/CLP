# Trabajo final: Contador ascendente/descendente controlado por UART

## 1. Planteamiento del proyecto

Se desarrollará e implementará en un dispositivo lógico programable (FPGA o CPLD) un contador binario de 8 bits cuyo sentido de conteo, inicio, pausa y reinicio se controlarán mediante comandos recibidos por una interfaz UART. El valor actual del contador se mostrará en los LED de la tarjeta de desarrollo y, cuando sea posible, también se enviará por UART como respuesta al usuario.

El proyecto integra conceptos de diseño digital síncrono: divisores de frecuencia, máquinas de estados finitos, registros, contadores, codificación de datos e implementación de un receptor/transmisor serial asíncrono. El diseño se realizará en HDL (Verilog o VHDL), se simulará antes de programar el dispositivo y se validará mediante un terminal serial en un computador.

## 2. Objetivos

### Objetivo general

Diseñar e implementar un contador ascendente y descendente controlado por UART en un circuito lógico programable.

### Objetivos específicos

- Implementar un módulo UART con configuración de 8 bits de datos, sin paridad y un bit de parada (8N1).
- Decodificar comandos seriales para controlar el estado y el sentido de conteo.
- Diseñar un contador binario síncrono de 8 bits con desbordamiento circular.
- Generar una señal de habilitación de conteo ajustable a partir del reloj de la tarjeta.
- Visualizar el valor del contador en ocho LED y responder por UART a las consultas de estado.
- Verificar el funcionamiento mediante simulación y pruebas en hardware.

## 3. Alcance funcional

El sistema operará con un reloj de la tarjeta de desarrollo y una velocidad UART inicialmente configurada en 9 600 baudios. Se utilizará un contador sin signo de 8 bits, por lo que su rango es de 0 a 255. El conteo será circular: al incrementar 255 pasará a 0, y al decrementar 0 pasará a 255.

Los comandos se enviarán como caracteres ASCII desde un terminal serial:

| Comando | Acción |
|---|---|
| `U` | Selecciona conteo ascendente. |
| `D` | Selecciona conteo descendente. |
| `S` | Inicia o reanuda el conteo. |
| `P` | Pausa el conteo y conserva el valor. |
| `R` | Reinicia el contador a `0` y lo deja pausado. |
| `V` | Envía por UART el valor actual y el estado del contador. |
| `+` | Aumenta la frecuencia de conteo a un nivel predefinido. |
| `-` | Disminuye la frecuencia de conteo a un nivel predefinido. |

Los comandos no reconocidos no modificarán el estado del sistema y producirán un mensaje de error por UART, si se implementa el transmisor de respuesta.

## 4. Arquitectura propuesta

```text
Terminal serial ── UART RX ── Decodificador de comandos ── Registro de control
                                                               │
Reloj de placa ── Divisor de frecuencia ── Enable ── Contador de 8 bits ── LED[7:0]
                                                               │
Terminal serial ◄──────────────────── UART TX ◄─ Formateador de estado
```

Módulos HDL previstos:

1. `uart_rx`: recibe un byte serial y genera una señal de dato válido.
2. `uart_tx`: transmite los mensajes de confirmación o consulta de valor.
3. `command_decoder`: interpreta los bytes ASCII y actualiza `run`, `direction` y `speed`.
4. `clock_enable`: obtiene pulsos de habilitación de 1 Hz, 2 Hz y 4 Hz, o los valores compatibles con el reloj disponible.
5. `counter`: registro síncrono de 8 bits que incrementa o decrementa cuando `run` y `enable` están activos.
6. `top`: integra los módulos, asigna pines y conecta LEDs, reloj y UART.

Todos los módulos usarán el mismo reloj de sistema. No se crearán relojes derivados para la lógica interna; el divisor generará una señal de habilitación de un ciclo para conservar un diseño síncrono y fácil de temporizar.

## 5. Recursos requeridos

- Tarjeta de desarrollo con FPGA o CPLD, reloj, al menos ocho LED y acceso a UART o convertidor USB-UART.
- Computador con terminal serial (por ejemplo, PuTTY, Tera Term, minicom o monitor serial).
- Herramienta de síntesis, simulación y programación compatible con la tarjeta.
- Cable USB o USB-UART.
- HDL: Verilog o VHDL.

## 6. Metodología y cronograma

| Etapa | Actividades | Evidencia |
|---|---|---|
| 1. Especificación | Definir reloj, tarjeta, baudios y asignación de pines. | Documento de requisitos y tabla de pines. |
| 2. Diseño | Elaborar diagrama de bloques y módulos HDL. | Código fuente y diagrama. |
| 3. Simulación | Probar recepción UART, comandos, pausas, reinicio y desbordamientos. | Banco de pruebas y formas de onda. |
| 4. Implementación | Sintetizar, asignar pines y programar el dispositivo. | Reporte de compilación. |
| 5. Validación | Enviar comandos desde el terminal y observar LED/respuestas. | Registro de pruebas, fotos o video. |
| 6. Presentación | Preparar informe y demostración. | Informe final y repositorio de código. |

## 7. Criterios de aceptación

El proyecto se considerará terminado si se verifica lo siguiente:

- El sistema recibe correctamente los comandos a la velocidad UART configurada.
- `U` y `D` cambian el sentido sin alterar de forma inesperada el valor actual.
- `S` inicia el conteo y `P` lo detiene conservando el valor mostrado.
- `R` establece el valor `0` y detiene el contador.
- Se comprueba el paso de `255` a `0` en modo ascendente y de `0` a `255` en modo descendente.
- Los LED representan el valor binario del contador.
- La consulta `V` devuelve el valor y estado correctos, si se incluye el módulo de transmisión UART.
- La simulación y la prueba en la tarjeta producen los mismos resultados funcionales.

## 8. Entregables

- Informe técnico con objetivos, arquitectura, diagramas y resultados.
- Código HDL modular y archivo de restricciones de pines.
- Banco de pruebas de simulación.
- Reporte de síntesis/implementación.
- Evidencia de la demostración física y guía breve de uso de los comandos.

## 9. Posibles mejoras

- Mostrar el contador en displays de siete segmentos en decimal o hexadecimal.
- Permitir cargar un valor inicial de dos dígitos hexadecimales por UART.
- Configurar libremente la velocidad de conteo desde el terminal.
- Incorporar checksum o reconocimiento de comandos para comunicaciones más robustas.
