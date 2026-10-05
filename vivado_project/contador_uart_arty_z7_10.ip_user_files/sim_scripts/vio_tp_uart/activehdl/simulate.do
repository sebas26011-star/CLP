onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+vio_tp_uart -L work -L secureip -O5 work.vio_tp_uart

do {wave.do}

view wave
view structure

do {vio_tp_uart.udo}

run -all

endsim

quit -force
