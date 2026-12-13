-makelib xcelium_lib/xilinx_vip -sv \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/axi_vip_if.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/clk_vip_if.sv" \
  "/media/sebastian/vivadoUSB/Vivado/2018.3/data/xilinx_vip/hdl/rst_vip_if.sv" \
-endlib
-makelib xcelium_lib/axi_infrastructure_v1_1_0 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_vip_v1_1_4 -sv \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/98af/hdl/axi_vip_v1_1_vl_rfs.sv" \
-endlib
-makelib xcelium_lib/processing_system7_vip_v1_0_6 -sv \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/70cf/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \
-endlib
-makelib xcelium_lib/work \
  "../../../bd/system_bd/ip/system_bd_processing_system7_0_1/sim/system_bd_processing_system7_0_1.v" \
-endlib
-makelib xcelium_lib/work \
  "../../../bd/system_bd/ipshared/902e/src/work/counter_axi_lite.vhd" \
  "../../../bd/system_bd/ip/system_bd_counter_axi_lite_0_0/sim/system_bd_counter_axi_lite_0_0.vhd" \
-endlib
-makelib xcelium_lib/generic_baseblocks_v2_1_0 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_3 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/simulation/fifo_generator_vlog_beh.v" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_3 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/hdl/fifo_generator_v13_2_rfs.vhd" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_3 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/64f4/hdl/fifo_generator_v13_2_rfs.v" \
-endlib
-makelib xcelium_lib/axi_data_fifo_v2_1_17 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/c4fd/hdl/axi_data_fifo_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_register_slice_v2_1_18 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/cc23/hdl/axi_register_slice_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_protocol_converter_v2_1_18 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/7a04/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/work \
  "../../../bd/system_bd/ip/system_bd_auto_pc_0/sim/system_bd_auto_pc_0.v" \
-endlib
-makelib xcelium_lib/lib_cdc_v1_0_2 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/proc_sys_reset_v5_0_13 \
  "../../../../contador_axi.srcs/sources_1/bd/system_bd/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/work \
  "../../../bd/system_bd/ip/system_bd_rst_ps7_0_100M_0/sim/system_bd_rst_ps7_0_100M_0.vhd" \
  "../../../bd/system_bd/ip/system_bd_ila_0_0/sim/system_bd_ila_0_0.vhd" \
  "../../../bd/system_bd/sim/system_bd.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

