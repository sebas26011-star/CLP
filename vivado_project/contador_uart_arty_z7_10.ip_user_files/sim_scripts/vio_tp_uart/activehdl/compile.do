vlib work
vlib activehdl

vlib activehdl/work
vlib activehdl/xil_defaultlib

vmap work activehdl/work
vmap xil_defaultlib activehdl/xil_defaultlib

vcom -work work -93 \
"../../../../contador_uart_arty_z7_10.srcs/sources_1/ip/vio_tp_uart/sim/vio_tp_uart.vhd" \


