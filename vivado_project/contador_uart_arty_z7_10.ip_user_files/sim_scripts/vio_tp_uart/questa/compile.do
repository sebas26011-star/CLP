vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/work
vlib questa_lib/msim/xil_defaultlib

vmap work questa_lib/msim/work
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vcom -work work -64 -93 \
"../../../../contador_uart_arty_z7_10.srcs/sources_1/ip/vio_tp_uart/sim/vio_tp_uart.vhd" \


