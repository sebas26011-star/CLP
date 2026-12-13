vlib work
vlib activehdl

vlib activehdl/xilinx_vip
vlib activehdl/axi_infrastructure_v1_1_0
vlib activehdl/axi_vip_v1_1_4
vlib activehdl/processing_system7_vip_v1_0_6
vlib activehdl/work
vlib activehdl/generic_baseblocks_v2_1_0
vlib activehdl/fifo_generator_v13_2_3
vlib activehdl/axi_data_fifo_v2_1_17
vlib activehdl/axi_register_slice_v2_1_18
vlib activehdl/axi_protocol_converter_v2_1_18
vlib activehdl/lib_cdc_v1_0_2
vlib activehdl/proc_sys_reset_v5_0_13
vlib activehdl/xil_defaultlib

vmap xilinx_vip activehdl/xilinx_vip
vmap axi_infrastructure_v1_1_0 activehdl/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_4 activehdl/axi_vip_v1_1_4
vmap processing_system7_vip_v1_0_6 activehdl/processing_system7_vip_v1_0_6
vmap work activehdl/work
vmap generic_baseblocks_v2_1_0 activehdl/generic_baseblocks_v2_1_0
vmap fifo_generator_v13_2_3 activehdl/fifo_generator_v13_2_3
vmap axi_data_fifo_v2_1_17 activehdl/axi_data_fifo_v2_1_17
vmap axi_register_slice_v2_1_18 activehdl/axi_register_slice_v2_1_18
vmap axi_protocol_converter_v2_1_18 activehdl/axi_protocol_converter_v2_1_18
vmap lib_cdc_v1_0_2 activehdl/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_13 activehdl/proc_sys_reset_v5_0_13
vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work xilinx_vip  -sv2k12 "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work axi_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_4  -sv2k12 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/98af/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_6  -sv2k12 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work work  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../bd/system_bd/ip/system_bd_processing_system7_0_1/sim/system_bd_processing_system7_0_1.v" \

vcom -work work -93 \
"../../../bd/system_bd/ipshared/902e/src/work/counter_axi_lite.vhd" \
"../../../bd/system_bd/ip/system_bd_counter_axi_lite_0_0/sim/system_bd_counter_axi_lite_0_0.vhd" \

vlog -work generic_baseblocks_v2_1_0  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work fifo_generator_v13_2_3  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_3 -93 \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_3  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_data_fifo_v2_1_17  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c4fd/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_18  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/cc23/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work axi_protocol_converter_v2_1_18  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7a04/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work work  -v2k5 "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_processing_system7_0_1" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/1b7e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/122e/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7d3c/hdl/verilog" "+incdir+../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c45e/hdl/verilog" "+incdir+/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/include" \
"../../../bd/system_bd/ip/system_bd_auto_pc_0/sim/system_bd_auto_pc_0.v" \

vcom -work lib_cdc_v1_0_2 -93 \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_13 -93 \
"../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work work -93 \
"../../../bd/system_bd/ip/system_bd_rst_ps7_0_100M_0/sim/system_bd_rst_ps7_0_100M_0.vhd" \
"../../../bd/system_bd/ip/system_bd_ila_0_0/sim/system_bd_ila_0_0.vhd" \
"../../../bd/system_bd/sim/system_bd.vhd" \

vlog -work work \
"glbl.v"

