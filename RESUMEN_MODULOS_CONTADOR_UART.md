# Resumen: contador y módulos UART

## Propósito del diseño

El sistema implementa un contador binario de 8 bits controlado por comandos enviados desde un terminal serial. El módulo superior conecta el contador con un receptor UART (`uart_rx`) y un transmisor UART (`uart_tx`). Los cuatro LED muestran los cuatro bits menos significativos del contador.

## Módulo `counter_uart_top` (contador y control)

- Mantiene el valor del contador en 8 bits y un divisor que produce un pulso de conteo cada segundo (`COUNT_HZ = 1` por defecto, con reloj de 125 MHz).
- En cada pulso, incrementa o decrementa el valor si el conteo está habilitado. Al ser de 8 bits, el conteo vuelve a cero después de 255 al incrementar, y pasa a 255 al decrementar desde cero.
- Interpreta los bytes recibidos como caracteres ASCII: `U` selecciona ascendente, `D` descendente, `S` inicia, `P` pausa y `R` reinicia a cero y pausa.
- Devuelve por UART (eco) cada byte recibido cuando el transmisor está disponible. Los LED presentan `count(3 downto 0)`.
- También existen entradas de control para VIO (`vio_run` y `vio_ascending`), útiles para controlar el contador desde Vivado.

## Módulo `uart_rx` (recepción serial)

UART transmite cada byte en formato 8N1: un bit de inicio en cero, ocho bits de datos y un bit de parada en uno. La línea permanece en uno cuando está inactiva.

1. La entrada asíncrona `rx` pasa por dos flip-flops sincronizadores para reducir problemas de sincronización con el reloj del sistema.
2. Al detectar el inicio (línea baja), espera medio tiempo de bit y comprueba que siga en cero; esto confirma el inicio y centra el muestreo.
3. Muestrea los ocho bits de datos, empezando por el menos significativo, con intervalos de un bit (`BIT_TICKS = CLK_FREQ_HZ / BAUD_RATE`).
4. Comprueba el bit de parada. Si es uno, entrega el byte en `data` y activa `data_valid` durante un ciclo de reloj.

## Módulo `uart_tx` (transmisión serial)

El transmisor recibe un pulso `start` y un byte `data`. Su máquina de estados recorre reposo, inicio, datos y parada:

1. En reposo, la línea `tx` está en uno. Al recibir `start`, copia el byte al registro de desplazamiento.
2. Envía el bit de inicio (cero) durante un tiempo de bit.
3. Envía los ocho bits, comenzando por el menos significativo, cada uno durante un tiempo de bit.
4. Envía el bit de parada (uno) y vuelve a reposo. `busy` indica que la transmisión está en curso.

Con los valores por defecto, el reloj es de 125 MHz y la velocidad serial es de 9 600 baudios; por tanto, cada bit dura aproximadamente 104 microsegundos.

## Cómo se relacionan

`uart_rx` recibe un comando y produce `rx_data` junto con un pulso `rx_valid`. El módulo superior actualiza dirección, marcha o reinicio del contador y solicita a `uart_tx` que reenvíe ese byte. El contador avanza a su ritmo de un pulso por segundo, independientemente de la velocidad de la comunicación serial.

## Guion sugerido para 10 minutos

- **1 min:** propósito general y diagrama conceptual de los tres módulos.
- **2 min:** contador, divisor de frecuencia y comandos `U`, `D`, `S`, `P`, `R`.
- **3 min:** recepción UART, formato 8N1 y detección/lectura de bits.
- **2 min:** transmisión UART y señal `busy`.
- **2 min:** recorrido de un comando completo y demostración: enviar `S`, `U` o `D`, observar el eco y los LED, y pausar con `P`.

### Idea para cerrar

El diseño separa la lógica de conteo de la comunicación: el receptor transforma bits seriales en un byte, el módulo superior interpreta ese byte y el transmisor puede confirmarlo mediante un eco.
