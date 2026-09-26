# Bitácora de desarrollo

## 2026-09-16 — Base del proyecto para Arty Z7-10

Se definió la plataforma: Digilent Arty Z7-10 (Zynq-7010, encapsulado `clg400`, grado `-1`) y lenguaje VHDL. El reloj de la PL usado por el diseño es de 125 MHz.

### Decisión de interfaz UART

El USB-UART integrado de la Arty Z7-10 está cableado al *Processing System* (PS) del Zynq mediante pines MIO; no es una entrada/salida física directa de la PL. Por ello, la primera versión, que es VHDL puro en la PL, utiliza un adaptador USB-UART externo de 3,3 V conectado al Pmod JA:

| Señal del diseño | Pmod | Pin FPGA | Conexión del adaptador |
|---|---|---|---|
| `rx` | JA1 | Y18 | TX del adaptador |
| `tx` | JA2 | Y19 | RX del adaptador |
| GND | GND del Pmod | — | GND del adaptador |

No se debe conectar una UART de 5 V: las E/S de la placa operan a 3,3 V.

### Archivos creados

- `src/uart_rx.vhd`: receptor UART 8N1 con sincronizador de entrada y 9 600 baudios.
- `src/uart_tx.vhd`: transmisor UART 8N1 a 9 600 baudios.
- `src/counter_uart_top.vhd`: módulo superior, contador circular de 8 bits y decodificación de comandos.
- `constraints/arty_z7_10.xdc`: reloj, botón de reinicio, LED y Pmod JA.
- `create_project.tcl`: creación reproducible del proyecto Vivado para `xc7z010clg400-1`.
- `README.md`: conexión, parámetros de terminal y pasos de compilación.

### Funcionalidad implementada

- Comandos ASCII `U`, `D`, `S`, `P` y `R`.
- Conteo circular de 8 bits a 1 Hz; inicia pausado y ascendente.
- Visualización de los cuatro bits menos significativos en los LED de la tarjeta.
- Eco del carácter recibido por UART, útil para confirmar la comunicación inicial.

### Pendiente inmediato

1. Crear el proyecto Vivado para la parte `xc7z010clg400-1`, añadir las fuentes y sintetizar.
2. Construir un banco de pruebas VHDL para verificar UART y comandos antes de probar en placa.
3. Implementar respuestas de texto y el comando `V` para reportar el valor completo del contador.

### Verificación local

No se encontró una instalación local de Vivado ni GHDL, por lo que la síntesis y simulación quedan pendientes de ejecutarse en un equipo que tenga una de esas herramientas.

### Fuentes de hardware

- Archivo oficial de restricciones de Digilent: `Digilent/digilent-xdc`, `Arty-Z7-10-Master.xdc`.
- Manual de referencia Arty Z7, sección “USB UART Bridge”: documenta que el USB-UART integrado usa el PS/UART0.
