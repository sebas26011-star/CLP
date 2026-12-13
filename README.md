# NOTA:
## Los archivos correspondientes a la materia MyS, se encuentran en la carpera "axi_counter"

# Contador UART — Arty Z7-10

Implementación VHDL de un contador binario ascendente/descendente, controlado mediante UART.

## Preparación de hardware

La UART integrada por USB de la Arty Z7-10 pertenece al PS del Zynq y no se conecta directamente al diseño VHDL de la PL. Para esta versión se necesita un adaptador USB-UART TTL de **3,3 V** conectado al Pmod JA:

| Adaptador | Arty Z7-10 |
|---|---|
| TX | JA1 |
| RX | JA2 |
| GND | GND |

El terminal serial debe configurarse como **9 600 baudios, 8 bits, sin paridad, 1 bit de parada (8N1), sin control de flujo**.

## Uso

Tras programar la FPGA, pulse `btn[1]` para reiniciar el sistema. Los comandos son caracteres ASCII en mayúscula:

| Tecla | Resultado |
|---|---|
| `U` | Selecciona incremento. |
| `D` | Selecciona decremento. |
| `S` | Inicia/reanuda. |
| `P` | Pausa. |
| `R` | Lleva el contador a cero y lo pausa. |

Cada byte recibido se devuelve como eco. Los cuatro LED muestran los bits menos significativos del contador de 8 bits.

## Crear el proyecto Vivado

Desde el directorio raíz del proyecto, ejecute:

```bash
vivado -mode batch -source create_project.tcl
```

También puede abrir Vivado, seleccionar **Tools → Run Tcl Script** y elegir `create_project.tcl`. El script crea el proyecto para `xc7z010clg400-1`, añade fuentes y restricciones, y fija `counter_uart_top` como módulo superior.

Después, ejecute *Run Synthesis*, *Run Implementation*, *Generate Bitstream* y programe la tarjeta por JTAG.

El progreso y las decisiones de diseño se registran en [docs/avance.md](docs/avance.md).
