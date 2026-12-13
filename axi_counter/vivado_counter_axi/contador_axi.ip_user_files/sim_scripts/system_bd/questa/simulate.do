onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib work system_bd_opt

do {wave.do}

view wave
view structure
view signals

do {system_bd.udo}

run -all

quit -force
