onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -t 1ps -L xil_defaultlib -L secureip -lib xil_defaultlib xil_defaultlib.counter_uart_VIO

do {wave.do}

view wave
view structure
view signals

do {counter_uart_VIO.udo}

run -all

quit -force
