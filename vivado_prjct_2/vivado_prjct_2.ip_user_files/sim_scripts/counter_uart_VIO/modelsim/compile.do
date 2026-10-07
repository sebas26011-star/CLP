vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../vivado_prjct_2.srcs/sources_1/ip/counter_uart_VIO/sim/counter_uart_VIO.vhd" \


