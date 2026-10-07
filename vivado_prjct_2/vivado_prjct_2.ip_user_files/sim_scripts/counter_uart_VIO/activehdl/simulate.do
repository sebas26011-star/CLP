onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+counter_uart_VIO -L xil_defaultlib -L secureip -O5 xil_defaultlib.counter_uart_VIO

do {wave.do}

view wave
view structure

do {counter_uart_VIO.udo}

run -all

endsim

quit -force
