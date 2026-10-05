onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -t 1ps -L work -L secureip -lib work work.vio_tp_uart

do {wave.do}

view wave
view structure
view signals

do {vio_tp_uart.udo}

run -all

quit -force
