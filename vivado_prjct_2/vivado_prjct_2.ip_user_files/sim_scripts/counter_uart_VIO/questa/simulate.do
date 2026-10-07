onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib counter_uart_VIO_opt

do {wave.do}

view wave
view structure
view signals

do {counter_uart_VIO.udo}

run -all

quit -force
