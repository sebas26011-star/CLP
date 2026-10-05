vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/work
vlib modelsim_lib/msim/xil_defaultlib

vmap work modelsim_lib/msim/work
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work work -64 -93 \
"../../../../contador_uart_arty_z7_10.srcs/sources_1/ip/vio_tp_uart/sim/vio_tp_uart.vhd" \


