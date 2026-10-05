onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib work vio_tp_uart_opt

do {wave.do}

view wave
view structure
view signals

do {vio_tp_uart.udo}

run -all

quit -force
