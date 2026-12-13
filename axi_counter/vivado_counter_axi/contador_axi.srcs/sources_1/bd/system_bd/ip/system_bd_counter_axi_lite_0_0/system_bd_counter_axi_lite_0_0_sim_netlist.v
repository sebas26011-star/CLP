// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (lin64) Build 2405991 Thu Dec  6 23:36:41 MST 2018
// Date        : Mon Dec  7 15:22:30 2026
// Host        : sebastian-pinto running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/sebastian/Documentos/especializacion_embebidos/CLP/CLP/axi_counter/vivado_counter_axi/contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_counter_axi_lite_0_0/system_bd_counter_axi_lite_0_0_sim_netlist.v
// Design      : system_bd_counter_axi_lite_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_bd_counter_axi_lite_0_0,counter_axi_lite,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "counter_axi_lite,Vivado 2018.3" *) 
(* NotValidForBitStream *)
module system_bd_counter_axi_lite_0_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    debug_count,
    debug_enable,
    debug_up,
    debug_tick);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_bd_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0" *) input s_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN system_bd_processing_system7_0_1_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWVALID" *) input s_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi AWREADY" *) output s_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WDATA" *) input [31:0]s_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WSTRB" *) input [3:0]s_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WVALID" *) input s_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi WREADY" *) output s_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BRESP" *) output [1:0]s_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BVALID" *) output s_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi BREADY" *) input s_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [5:0]s_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;
  output [7:0]debug_count;
  output debug_enable;
  output debug_up;
  output debug_tick;

  wire \<const0> ;
  wire [7:0]debug_count;
  wire debug_enable;
  wire debug_tick;
  wire debug_up;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  system_bd_counter_axi_lite_0_0_counter_axi_lite U0
       (.Q(debug_count),
        .bvalid_i_reg_0(s_axi_bvalid),
        .\control_reg_reg[0]_0 (debug_enable),
        .\control_reg_reg[1]_0 (debug_up),
        .debug_tick(debug_tick),
        .rvalid_i_reg_0(s_axi_rvalid),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr[5:2]),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[5:2]),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "counter_axi_lite" *) 
module system_bd_counter_axi_lite_0_0_counter_axi_lite
   (\control_reg_reg[0]_0 ,
    Q,
    \control_reg_reg[1]_0 ,
    rvalid_i_reg_0,
    s_axi_rdata,
    bvalid_i_reg_0,
    s_axi_awready,
    s_axi_wready,
    debug_tick,
    s_axi_arready,
    s_axi_aresetn,
    s_axi_arvalid,
    s_axi_aclk,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_araddr,
    s_axi_bready,
    s_axi_rready);
  output \control_reg_reg[0]_0 ;
  output [7:0]Q;
  output \control_reg_reg[1]_0 ;
  output rvalid_i_reg_0;
  output [31:0]s_axi_rdata;
  output bvalid_i_reg_0;
  output s_axi_awready;
  output s_axi_wready;
  output debug_tick;
  output s_axi_arready;
  input s_axi_aresetn;
  input s_axi_arvalid;
  input s_axi_aclk;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input [3:0]s_axi_awaddr;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [3:0]s_axi_araddr;
  input s_axi_bready;
  input s_axi_rready;

  wire [7:0]Q;
  wire aw_pending_i_1_n_0;
  wire aw_pending_reg_n_0;
  wire \awaddr_hold[2]_i_1_n_0 ;
  wire \awaddr_hold[3]_i_1_n_0 ;
  wire \awaddr_hold[4]_i_1_n_0 ;
  wire \awaddr_hold[5]_i_1_n_0 ;
  wire \awaddr_hold_reg_n_0_[2] ;
  wire \awaddr_hold_reg_n_0_[3] ;
  wire \awaddr_hold_reg_n_0_[4] ;
  wire \awaddr_hold_reg_n_0_[5] ;
  wire bvalid_i_i_2_n_0;
  wire bvalid_i_reg_0;
  wire control_reg;
  wire \control_reg[0]_i_1_n_0 ;
  wire \control_reg[0]_i_2_n_0 ;
  wire \control_reg[1]_i_1_n_0 ;
  wire \control_reg_reg[0]_0 ;
  wire \control_reg_reg[1]_0 ;
  wire count_reg0_carry__0_n_2;
  wire count_reg0_carry__0_n_3;
  wire count_reg0_carry__0_n_5;
  wire count_reg0_carry__0_n_6;
  wire count_reg0_carry__0_n_7;
  wire count_reg0_carry_i_1__0_n_0;
  wire count_reg0_carry_i_1_n_0;
  wire count_reg0_carry_i_2__0_n_0;
  wire count_reg0_carry_i_2_n_0;
  wire count_reg0_carry_i_3__0_n_0;
  wire count_reg0_carry_i_3_n_0;
  wire count_reg0_carry_i_4_n_0;
  wire count_reg0_carry_n_0;
  wire count_reg0_carry_n_1;
  wire count_reg0_carry_n_2;
  wire count_reg0_carry_n_3;
  wire count_reg0_carry_n_4;
  wire count_reg0_carry_n_5;
  wire count_reg0_carry_n_6;
  wire count_reg0_carry_n_7;
  wire \count_reg[0]_i_1_n_0 ;
  wire \count_reg[0]_i_2_n_0 ;
  wire \count_reg[1]_i_1_n_0 ;
  wire \count_reg[1]_i_2_n_0 ;
  wire \count_reg[2]_i_1_n_0 ;
  wire \count_reg[2]_i_2_n_0 ;
  wire \count_reg[3]_i_1_n_0 ;
  wire \count_reg[3]_i_2_n_0 ;
  wire \count_reg[4]_i_1_n_0 ;
  wire \count_reg[4]_i_2_n_0 ;
  wire \count_reg[5]_i_1_n_0 ;
  wire \count_reg[5]_i_2_n_0 ;
  wire \count_reg[6]_i_1_n_0 ;
  wire \count_reg[6]_i_2_n_0 ;
  wire \count_reg[7]_i_10_n_0 ;
  wire \count_reg[7]_i_11_n_0 ;
  wire \count_reg[7]_i_12_n_0 ;
  wire \count_reg[7]_i_13_n_0 ;
  wire \count_reg[7]_i_14_n_0 ;
  wire \count_reg[7]_i_15_n_0 ;
  wire \count_reg[7]_i_1_n_0 ;
  wire \count_reg[7]_i_2_n_0 ;
  wire \count_reg[7]_i_3_n_0 ;
  wire \count_reg[7]_i_4_n_0 ;
  wire \count_reg[7]_i_5_n_0 ;
  wire \count_reg[7]_i_6_n_0 ;
  wire \count_reg[7]_i_7_n_0 ;
  wire \count_reg[7]_i_8_n_0 ;
  wire \count_reg[7]_i_9_n_0 ;
  wire debug_tick;
  wire [31:0]merge_bytes;
  wire [31:1]minusOp;
  wire minusOp_carry__0_i_1_n_0;
  wire minusOp_carry__0_i_2_n_0;
  wire minusOp_carry__0_i_3_n_0;
  wire minusOp_carry__0_i_4_n_0;
  wire minusOp_carry__0_n_0;
  wire minusOp_carry__0_n_1;
  wire minusOp_carry__0_n_2;
  wire minusOp_carry__0_n_3;
  wire minusOp_carry__1_i_1_n_0;
  wire minusOp_carry__1_i_2_n_0;
  wire minusOp_carry__1_i_3_n_0;
  wire minusOp_carry__1_i_4_n_0;
  wire minusOp_carry__1_n_0;
  wire minusOp_carry__1_n_1;
  wire minusOp_carry__1_n_2;
  wire minusOp_carry__1_n_3;
  wire minusOp_carry__2_i_1_n_0;
  wire minusOp_carry__2_i_2_n_0;
  wire minusOp_carry__2_i_3_n_0;
  wire minusOp_carry__2_i_4_n_0;
  wire minusOp_carry__2_n_0;
  wire minusOp_carry__2_n_1;
  wire minusOp_carry__2_n_2;
  wire minusOp_carry__2_n_3;
  wire minusOp_carry__3_i_1_n_0;
  wire minusOp_carry__3_i_2_n_0;
  wire minusOp_carry__3_i_3_n_0;
  wire minusOp_carry__3_i_4_n_0;
  wire minusOp_carry__3_n_0;
  wire minusOp_carry__3_n_1;
  wire minusOp_carry__3_n_2;
  wire minusOp_carry__3_n_3;
  wire minusOp_carry__4_i_1_n_0;
  wire minusOp_carry__4_i_2_n_0;
  wire minusOp_carry__4_i_3_n_0;
  wire minusOp_carry__4_i_4_n_0;
  wire minusOp_carry__4_n_0;
  wire minusOp_carry__4_n_1;
  wire minusOp_carry__4_n_2;
  wire minusOp_carry__4_n_3;
  wire minusOp_carry__5_i_1_n_0;
  wire minusOp_carry__5_i_2_n_0;
  wire minusOp_carry__5_i_3_n_0;
  wire minusOp_carry__5_i_4_n_0;
  wire minusOp_carry__5_n_0;
  wire minusOp_carry__5_n_1;
  wire minusOp_carry__5_n_2;
  wire minusOp_carry__5_n_3;
  wire minusOp_carry__6_i_1_n_0;
  wire minusOp_carry__6_i_2_n_0;
  wire minusOp_carry__6_i_3_n_0;
  wire minusOp_carry__6_n_2;
  wire minusOp_carry__6_n_3;
  wire minusOp_carry_i_1_n_0;
  wire minusOp_carry_i_2_n_0;
  wire minusOp_carry_i_3_n_0;
  wire minusOp_carry_i_4_n_0;
  wire minusOp_carry_n_0;
  wire minusOp_carry_n_1;
  wire minusOp_carry_n_2;
  wire minusOp_carry_n_3;
  wire p_0_in;
  wire p_0_in2_in;
  wire [31:0]p_1_in;
  wire [7:0]p_1_in_0;
  wire [31:0]p_2_in;
  wire period_reg;
  wire \period_reg[31]_i_10_n_0 ;
  wire \period_reg[31]_i_11_n_0 ;
  wire \period_reg[31]_i_12_n_0 ;
  wire \period_reg[31]_i_13_n_0 ;
  wire \period_reg[31]_i_14_n_0 ;
  wire \period_reg[31]_i_15_n_0 ;
  wire \period_reg[31]_i_16_n_0 ;
  wire \period_reg[31]_i_17_n_0 ;
  wire \period_reg[31]_i_18_n_0 ;
  wire \period_reg[31]_i_19_n_0 ;
  wire \period_reg[31]_i_20_n_0 ;
  wire \period_reg[31]_i_21_n_0 ;
  wire \period_reg[31]_i_3_n_0 ;
  wire \period_reg[31]_i_4_n_0 ;
  wire \period_reg[31]_i_5_n_0 ;
  wire \period_reg[31]_i_6_n_0 ;
  wire \period_reg[31]_i_7_n_0 ;
  wire \period_reg[31]_i_8_n_0 ;
  wire \period_reg_reg_n_0_[0] ;
  wire \period_reg_reg_n_0_[10] ;
  wire \period_reg_reg_n_0_[11] ;
  wire \period_reg_reg_n_0_[12] ;
  wire \period_reg_reg_n_0_[13] ;
  wire \period_reg_reg_n_0_[14] ;
  wire \period_reg_reg_n_0_[15] ;
  wire \period_reg_reg_n_0_[16] ;
  wire \period_reg_reg_n_0_[17] ;
  wire \period_reg_reg_n_0_[18] ;
  wire \period_reg_reg_n_0_[19] ;
  wire \period_reg_reg_n_0_[1] ;
  wire \period_reg_reg_n_0_[20] ;
  wire \period_reg_reg_n_0_[21] ;
  wire \period_reg_reg_n_0_[22] ;
  wire \period_reg_reg_n_0_[23] ;
  wire \period_reg_reg_n_0_[2] ;
  wire \period_reg_reg_n_0_[3] ;
  wire \period_reg_reg_n_0_[4] ;
  wire \period_reg_reg_n_0_[5] ;
  wire \period_reg_reg_n_0_[6] ;
  wire \period_reg_reg_n_0_[7] ;
  wire \period_reg_reg_n_0_[8] ;
  wire \period_reg_reg_n_0_[9] ;
  wire [31:1]plusOp;
  wire plusOp_carry__0_n_0;
  wire plusOp_carry__0_n_1;
  wire plusOp_carry__0_n_2;
  wire plusOp_carry__0_n_3;
  wire plusOp_carry__1_n_0;
  wire plusOp_carry__1_n_1;
  wire plusOp_carry__1_n_2;
  wire plusOp_carry__1_n_3;
  wire plusOp_carry__2_n_0;
  wire plusOp_carry__2_n_1;
  wire plusOp_carry__2_n_2;
  wire plusOp_carry__2_n_3;
  wire plusOp_carry__3_n_0;
  wire plusOp_carry__3_n_1;
  wire plusOp_carry__3_n_2;
  wire plusOp_carry__3_n_3;
  wire plusOp_carry__4_n_0;
  wire plusOp_carry__4_n_1;
  wire plusOp_carry__4_n_2;
  wire plusOp_carry__4_n_3;
  wire plusOp_carry__5_n_0;
  wire plusOp_carry__5_n_1;
  wire plusOp_carry__5_n_2;
  wire plusOp_carry__5_n_3;
  wire plusOp_carry__6_n_2;
  wire plusOp_carry__6_n_3;
  wire plusOp_carry_n_0;
  wire plusOp_carry_n_1;
  wire plusOp_carry_n_2;
  wire plusOp_carry_n_3;
  wire \rdata_i[0]_i_2_n_0 ;
  wire \rdata_i[2]_i_2_n_0 ;
  wire \rdata_i[31]_i_1_n_0 ;
  wire rvalid_i_i_1_n_0;
  wire rvalid_i_reg_0;
  wire s_axi_aclk;
  wire [3:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire tick1__10;
  wire tick1_carry__0_i_1_n_0;
  wire tick1_carry__0_i_2_n_0;
  wire tick1_carry__0_i_3_n_0;
  wire tick1_carry__0_i_4_n_0;
  wire tick1_carry__0_n_0;
  wire tick1_carry__0_n_1;
  wire tick1_carry__0_n_2;
  wire tick1_carry__0_n_3;
  wire tick1_carry__1_i_1_n_0;
  wire tick1_carry__1_i_2_n_0;
  wire tick1_carry__1_i_3_n_0;
  wire tick1_carry__1_n_2;
  wire tick1_carry__1_n_3;
  wire tick1_carry_i_1_n_0;
  wire tick1_carry_i_2_n_0;
  wire tick1_carry_i_3_n_0;
  wire tick1_carry_i_4_n_0;
  wire tick1_carry_n_0;
  wire tick1_carry_n_1;
  wire tick1_carry_n_2;
  wire tick1_carry_n_3;
  wire [31:0]tick_count;
  wire \tick_count[31]_i_1_n_0 ;
  wire \tick_count[31]_i_2_n_0 ;
  wire \tick_count[31]_i_4_n_0 ;
  wire tick_pulse_i_1_n_0;
  wire v_counter_override1;
  wire w_pending_i_1_n_0;
  wire w_pending_reg_n_0;
  wire [31:0]wdata_hold;
  wire \wdata_hold[0]_i_1_n_0 ;
  wire \wdata_hold[10]_i_1_n_0 ;
  wire \wdata_hold[11]_i_1_n_0 ;
  wire \wdata_hold[12]_i_1_n_0 ;
  wire \wdata_hold[13]_i_1_n_0 ;
  wire \wdata_hold[14]_i_1_n_0 ;
  wire \wdata_hold[15]_i_1_n_0 ;
  wire \wdata_hold[16]_i_1_n_0 ;
  wire \wdata_hold[17]_i_1_n_0 ;
  wire \wdata_hold[18]_i_1_n_0 ;
  wire \wdata_hold[19]_i_1_n_0 ;
  wire \wdata_hold[1]_i_1_n_0 ;
  wire \wdata_hold[20]_i_1_n_0 ;
  wire \wdata_hold[21]_i_1_n_0 ;
  wire \wdata_hold[22]_i_1_n_0 ;
  wire \wdata_hold[23]_i_1_n_0 ;
  wire \wdata_hold[24]_i_1_n_0 ;
  wire \wdata_hold[25]_i_1_n_0 ;
  wire \wdata_hold[26]_i_1_n_0 ;
  wire \wdata_hold[27]_i_1_n_0 ;
  wire \wdata_hold[28]_i_1_n_0 ;
  wire \wdata_hold[29]_i_1_n_0 ;
  wire \wdata_hold[30]_i_1_n_0 ;
  wire \wdata_hold[31]_i_1_n_0 ;
  wire \wdata_hold[3]_i_1_n_0 ;
  wire \wdata_hold[4]_i_1_n_0 ;
  wire \wdata_hold[5]_i_1_n_0 ;
  wire \wdata_hold[6]_i_1_n_0 ;
  wire \wdata_hold[7]_i_1_n_0 ;
  wire \wdata_hold[8]_i_1_n_0 ;
  wire \wdata_hold[9]_i_1_n_0 ;
  wire [3:0]wstrb_hold;
  wire \wstrb_hold[0]_i_1_n_0 ;
  wire \wstrb_hold[1]_i_1_n_0 ;
  wire \wstrb_hold[2]_i_1_n_0 ;
  wire \wstrb_hold[3]_i_1_n_0 ;
  wire [3:2]NLW_count_reg0_carry__0_CO_UNCONNECTED;
  wire [3:3]NLW_count_reg0_carry__0_O_UNCONNECTED;
  wire [3:2]NLW_minusOp_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_minusOp_carry__6_O_UNCONNECTED;
  wire [3:2]NLW_plusOp_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_plusOp_carry__6_O_UNCONNECTED;
  wire [3:0]NLW_tick1_carry_O_UNCONNECTED;
  wire [3:0]NLW_tick1_carry__0_O_UNCONNECTED;
  wire [3:3]NLW_tick1_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_tick1_carry__1_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAA020002AA020000)) 
    aw_pending_i_1
       (.I0(s_axi_aresetn),
        .I1(w_pending_reg_n_0),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(aw_pending_reg_n_0),
        .I5(s_axi_awvalid),
        .O(aw_pending_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    aw_pending_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(aw_pending_i_1_n_0),
        .Q(aw_pending_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[2]_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awvalid),
        .I2(aw_pending_reg_n_0),
        .I3(bvalid_i_reg_0),
        .I4(\awaddr_hold_reg_n_0_[2] ),
        .O(\awaddr_hold[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[3]_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awvalid),
        .I2(aw_pending_reg_n_0),
        .I3(bvalid_i_reg_0),
        .I4(\awaddr_hold_reg_n_0_[3] ),
        .O(\awaddr_hold[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[4]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awvalid),
        .I2(aw_pending_reg_n_0),
        .I3(bvalid_i_reg_0),
        .I4(\awaddr_hold_reg_n_0_[4] ),
        .O(\awaddr_hold[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \awaddr_hold[5]_i_1 
       (.I0(s_axi_awaddr[3]),
        .I1(s_axi_awvalid),
        .I2(aw_pending_reg_n_0),
        .I3(bvalid_i_reg_0),
        .I4(\awaddr_hold_reg_n_0_[5] ),
        .O(\awaddr_hold[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[2]_i_1_n_0 ),
        .Q(\awaddr_hold_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[3]_i_1_n_0 ),
        .Q(\awaddr_hold_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_hold_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[4]_i_1_n_0 ),
        .Q(\awaddr_hold_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_hold_reg[5] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\awaddr_hold[5]_i_1_n_0 ),
        .Q(\awaddr_hold_reg_n_0_[5] ),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    bvalid_i_i_1
       (.I0(s_axi_aresetn),
        .O(p_0_in));
  LUT6 #(
    .INIT(64'h55FC55FC55FC5500)) 
    bvalid_i_i_2
       (.I0(s_axi_bready),
        .I1(s_axi_awvalid),
        .I2(aw_pending_reg_n_0),
        .I3(bvalid_i_reg_0),
        .I4(s_axi_wvalid),
        .I5(w_pending_reg_n_0),
        .O(bvalid_i_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    bvalid_i_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(bvalid_i_i_2_n_0),
        .Q(bvalid_i_reg_0),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \control_reg[0]_i_1 
       (.I0(wdata_hold[0]),
        .I1(\control_reg[0]_i_2_n_0 ),
        .I2(s_axi_wdata[0]),
        .I3(control_reg),
        .I4(\control_reg_reg[0]_0 ),
        .O(\control_reg[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hEF)) 
    \control_reg[0]_i_2 
       (.I0(w_pending_reg_n_0),
        .I1(bvalid_i_reg_0),
        .I2(s_axi_wvalid),
        .O(\control_reg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000E20000)) 
    \control_reg[0]_i_3 
       (.I0(s_axi_wstrb[0]),
        .I1(\control_reg[0]_i_2_n_0 ),
        .I2(wstrb_hold[0]),
        .I3(\awaddr_hold[3]_i_1_n_0 ),
        .I4(\period_reg[31]_i_3_n_0 ),
        .I5(\awaddr_hold[2]_i_1_n_0 ),
        .O(control_reg));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \control_reg[1]_i_1 
       (.I0(wdata_hold[1]),
        .I1(\control_reg[0]_i_2_n_0 ),
        .I2(s_axi_wdata[1]),
        .I3(control_reg),
        .I4(\control_reg_reg[1]_0 ),
        .O(\control_reg[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \control_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\control_reg[0]_i_1_n_0 ),
        .Q(\control_reg_reg[0]_0 ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \control_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\control_reg[1]_i_1_n_0 ),
        .Q(\control_reg_reg[1]_0 ),
        .R(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 count_reg0_carry
       (.CI(1'b0),
        .CO({count_reg0_carry_n_0,count_reg0_carry_n_1,count_reg0_carry_n_2,count_reg0_carry_n_3}),
        .CYINIT(Q[0]),
        .DI({Q[3:1],\control_reg_reg[1]_0 }),
        .O({count_reg0_carry_n_4,count_reg0_carry_n_5,count_reg0_carry_n_6,count_reg0_carry_n_7}),
        .S({count_reg0_carry_i_1_n_0,count_reg0_carry_i_2_n_0,count_reg0_carry_i_3_n_0,count_reg0_carry_i_4_n_0}));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 count_reg0_carry__0
       (.CI(count_reg0_carry_n_0),
        .CO({NLW_count_reg0_carry__0_CO_UNCONNECTED[3:2],count_reg0_carry__0_n_2,count_reg0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[5:4]}),
        .O({NLW_count_reg0_carry__0_O_UNCONNECTED[3],count_reg0_carry__0_n_5,count_reg0_carry__0_n_6,count_reg0_carry__0_n_7}),
        .S({1'b0,count_reg0_carry_i_1__0_n_0,count_reg0_carry_i_2__0_n_0,count_reg0_carry_i_3__0_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_1
       (.I0(Q[3]),
        .I1(Q[4]),
        .O(count_reg0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_1__0
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(count_reg0_carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_2
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(count_reg0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_2__0
       (.I0(Q[5]),
        .I1(Q[6]),
        .O(count_reg0_carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_3
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(count_reg0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_3__0
       (.I0(Q[4]),
        .I1(Q[5]),
        .O(count_reg0_carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    count_reg0_carry_i_4
       (.I0(Q[1]),
        .I1(\control_reg_reg[1]_0 ),
        .O(count_reg0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hEFFFFFFF01000000)) 
    \count_reg[0]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(Q[0]),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[0]_i_2_n_0 ),
        .O(\count_reg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[0]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[0]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[0]),
        .O(\count_reg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[1]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry_n_7),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[1]_i_2_n_0 ),
        .O(\count_reg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[1]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[1]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[1]),
        .O(\count_reg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[2]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry_n_6),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[2]_i_2_n_0 ),
        .O(\count_reg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[2]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[2]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[2]),
        .O(\count_reg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[3]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry_n_5),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[3]_i_2_n_0 ),
        .O(\count_reg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[3]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[3]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[3]),
        .O(\count_reg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[4]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry_n_4),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[4]_i_2_n_0 ),
        .O(\count_reg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[4]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[4]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[4]),
        .O(\count_reg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[5]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry__0_n_7),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[5]_i_2_n_0 ),
        .O(\count_reg[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[5]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[5]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[5]),
        .O(\count_reg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[6]_i_1 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry__0_n_6),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[6]_i_2_n_0 ),
        .O(\count_reg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[6]_i_2 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[6]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[6]),
        .O(\count_reg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h444444444444F444)) 
    \count_reg[7]_i_1 
       (.I0(\count_reg[7]_i_3_n_0 ),
        .I1(\count_reg[7]_i_4_n_0 ),
        .I2(\control_reg_reg[0]_0 ),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(period_reg),
        .I5(\count_reg[7]_i_6_n_0 ),
        .O(\count_reg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \count_reg[7]_i_10 
       (.I0(\period_reg_reg_n_0_[3] ),
        .I1(\period_reg_reg_n_0_[2] ),
        .I2(\period_reg_reg_n_0_[1] ),
        .I3(\period_reg_reg_n_0_[0] ),
        .I4(\count_reg[7]_i_14_n_0 ),
        .O(\count_reg[7]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count_reg[7]_i_11 
       (.I0(\period_reg_reg_n_0_[11] ),
        .I1(\period_reg_reg_n_0_[8] ),
        .I2(\period_reg_reg_n_0_[10] ),
        .I3(\period_reg_reg_n_0_[9] ),
        .I4(\count_reg[7]_i_15_n_0 ),
        .O(\count_reg[7]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_reg[7]_i_12 
       (.I0(\period_reg_reg_n_0_[20] ),
        .I1(\period_reg_reg_n_0_[21] ),
        .I2(\period_reg_reg_n_0_[22] ),
        .I3(\period_reg_reg_n_0_[23] ),
        .O(\count_reg[7]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_reg[7]_i_13 
       (.I0(p_1_in_0[4]),
        .I1(p_1_in_0[5]),
        .I2(p_1_in_0[6]),
        .I3(p_1_in_0[7]),
        .O(\count_reg[7]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_reg[7]_i_14 
       (.I0(\period_reg_reg_n_0_[4] ),
        .I1(\period_reg_reg_n_0_[5] ),
        .I2(\period_reg_reg_n_0_[6] ),
        .I3(\period_reg_reg_n_0_[7] ),
        .O(\count_reg[7]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_reg[7]_i_15 
       (.I0(\period_reg_reg_n_0_[12] ),
        .I1(\period_reg_reg_n_0_[13] ),
        .I2(\period_reg_reg_n_0_[14] ),
        .I3(\period_reg_reg_n_0_[15] ),
        .O(\count_reg[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFF10000000)) 
    \count_reg[7]_i_2 
       (.I0(period_reg),
        .I1(\count_reg[7]_i_6_n_0 ),
        .I2(count_reg0_carry__0_n_5),
        .I3(\count_reg[7]_i_5_n_0 ),
        .I4(\control_reg_reg[0]_0 ),
        .I5(\count_reg[7]_i_7_n_0 ),
        .O(\count_reg[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000001055555515)) 
    \count_reg[7]_i_3 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[2]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[2]),
        .O(\count_reg[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h20222000)) 
    \count_reg[7]_i_4 
       (.I0(\period_reg[31]_i_3_n_0 ),
        .I1(\awaddr_hold[3]_i_1_n_0 ),
        .I2(wstrb_hold[0]),
        .I3(\control_reg[0]_i_2_n_0 ),
        .I4(s_axi_wstrb[0]),
        .O(\count_reg[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA8AA)) 
    \count_reg[7]_i_5 
       (.I0(tick1__10),
        .I1(\count_reg[7]_i_8_n_0 ),
        .I2(\count_reg[7]_i_9_n_0 ),
        .I3(\count_reg[7]_i_10_n_0 ),
        .I4(\count_reg[7]_i_11_n_0 ),
        .O(\count_reg[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAAA808)) 
    \count_reg[7]_i_6 
       (.I0(\period_reg[31]_i_3_n_0 ),
        .I1(s_axi_wstrb[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(wstrb_hold[0]),
        .I4(\awaddr_hold[2]_i_1_n_0 ),
        .I5(\awaddr_hold[3]_i_1_n_0 ),
        .O(\count_reg[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAA8A00000080)) 
    \count_reg[7]_i_7 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(s_axi_wdata[7]),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(w_pending_reg_n_0),
        .I5(wdata_hold[7]),
        .O(\count_reg[7]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count_reg[7]_i_8 
       (.I0(\period_reg_reg_n_0_[19] ),
        .I1(\period_reg_reg_n_0_[16] ),
        .I2(\period_reg_reg_n_0_[18] ),
        .I3(\period_reg_reg_n_0_[17] ),
        .I4(\count_reg[7]_i_12_n_0 ),
        .O(\count_reg[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count_reg[7]_i_9 
       (.I0(p_1_in_0[3]),
        .I1(p_1_in_0[0]),
        .I2(p_1_in_0[2]),
        .I3(p_1_in_0[1]),
        .I4(\count_reg[7]_i_13_n_0 ),
        .O(\count_reg[7]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[0]_i_1_n_0 ),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[1]_i_1_n_0 ),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[2]_i_1_n_0 ),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[3]_i_1_n_0 ),
        .Q(Q[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[4]_i_1_n_0 ),
        .Q(Q[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[5]_i_1_n_0 ),
        .Q(Q[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[6]_i_1_n_0 ),
        .Q(Q[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\count_reg[7]_i_1_n_0 ),
        .D(\count_reg[7]_i_2_n_0 ),
        .Q(Q[7]),
        .R(p_0_in));
  CARRY4 minusOp_carry
       (.CI(1'b0),
        .CO({minusOp_carry_n_0,minusOp_carry_n_1,minusOp_carry_n_2,minusOp_carry_n_3}),
        .CYINIT(\period_reg_reg_n_0_[0] ),
        .DI({\period_reg_reg_n_0_[4] ,\period_reg_reg_n_0_[3] ,\period_reg_reg_n_0_[2] ,\period_reg_reg_n_0_[1] }),
        .O(minusOp[4:1]),
        .S({minusOp_carry_i_1_n_0,minusOp_carry_i_2_n_0,minusOp_carry_i_3_n_0,minusOp_carry_i_4_n_0}));
  CARRY4 minusOp_carry__0
       (.CI(minusOp_carry_n_0),
        .CO({minusOp_carry__0_n_0,minusOp_carry__0_n_1,minusOp_carry__0_n_2,minusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\period_reg_reg_n_0_[8] ,\period_reg_reg_n_0_[7] ,\period_reg_reg_n_0_[6] ,\period_reg_reg_n_0_[5] }),
        .O(minusOp[8:5]),
        .S({minusOp_carry__0_i_1_n_0,minusOp_carry__0_i_2_n_0,minusOp_carry__0_i_3_n_0,minusOp_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_1
       (.I0(\period_reg_reg_n_0_[8] ),
        .O(minusOp_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_2
       (.I0(\period_reg_reg_n_0_[7] ),
        .O(minusOp_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_3
       (.I0(\period_reg_reg_n_0_[6] ),
        .O(minusOp_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_4
       (.I0(\period_reg_reg_n_0_[5] ),
        .O(minusOp_carry__0_i_4_n_0));
  CARRY4 minusOp_carry__1
       (.CI(minusOp_carry__0_n_0),
        .CO({minusOp_carry__1_n_0,minusOp_carry__1_n_1,minusOp_carry__1_n_2,minusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\period_reg_reg_n_0_[12] ,\period_reg_reg_n_0_[11] ,\period_reg_reg_n_0_[10] ,\period_reg_reg_n_0_[9] }),
        .O(minusOp[12:9]),
        .S({minusOp_carry__1_i_1_n_0,minusOp_carry__1_i_2_n_0,minusOp_carry__1_i_3_n_0,minusOp_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_1
       (.I0(\period_reg_reg_n_0_[12] ),
        .O(minusOp_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_2
       (.I0(\period_reg_reg_n_0_[11] ),
        .O(minusOp_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_3
       (.I0(\period_reg_reg_n_0_[10] ),
        .O(minusOp_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_4
       (.I0(\period_reg_reg_n_0_[9] ),
        .O(minusOp_carry__1_i_4_n_0));
  CARRY4 minusOp_carry__2
       (.CI(minusOp_carry__1_n_0),
        .CO({minusOp_carry__2_n_0,minusOp_carry__2_n_1,minusOp_carry__2_n_2,minusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\period_reg_reg_n_0_[16] ,\period_reg_reg_n_0_[15] ,\period_reg_reg_n_0_[14] ,\period_reg_reg_n_0_[13] }),
        .O(minusOp[16:13]),
        .S({minusOp_carry__2_i_1_n_0,minusOp_carry__2_i_2_n_0,minusOp_carry__2_i_3_n_0,minusOp_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_1
       (.I0(\period_reg_reg_n_0_[16] ),
        .O(minusOp_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_2
       (.I0(\period_reg_reg_n_0_[15] ),
        .O(minusOp_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_3
       (.I0(\period_reg_reg_n_0_[14] ),
        .O(minusOp_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_4
       (.I0(\period_reg_reg_n_0_[13] ),
        .O(minusOp_carry__2_i_4_n_0));
  CARRY4 minusOp_carry__3
       (.CI(minusOp_carry__2_n_0),
        .CO({minusOp_carry__3_n_0,minusOp_carry__3_n_1,minusOp_carry__3_n_2,minusOp_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\period_reg_reg_n_0_[20] ,\period_reg_reg_n_0_[19] ,\period_reg_reg_n_0_[18] ,\period_reg_reg_n_0_[17] }),
        .O(minusOp[20:17]),
        .S({minusOp_carry__3_i_1_n_0,minusOp_carry__3_i_2_n_0,minusOp_carry__3_i_3_n_0,minusOp_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_1
       (.I0(\period_reg_reg_n_0_[20] ),
        .O(minusOp_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_2
       (.I0(\period_reg_reg_n_0_[19] ),
        .O(minusOp_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_3
       (.I0(\period_reg_reg_n_0_[18] ),
        .O(minusOp_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_4
       (.I0(\period_reg_reg_n_0_[17] ),
        .O(minusOp_carry__3_i_4_n_0));
  CARRY4 minusOp_carry__4
       (.CI(minusOp_carry__3_n_0),
        .CO({minusOp_carry__4_n_0,minusOp_carry__4_n_1,minusOp_carry__4_n_2,minusOp_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({p_1_in_0[0],\period_reg_reg_n_0_[23] ,\period_reg_reg_n_0_[22] ,\period_reg_reg_n_0_[21] }),
        .O(minusOp[24:21]),
        .S({minusOp_carry__4_i_1_n_0,minusOp_carry__4_i_2_n_0,minusOp_carry__4_i_3_n_0,minusOp_carry__4_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_1
       (.I0(p_1_in_0[0]),
        .O(minusOp_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_2
       (.I0(\period_reg_reg_n_0_[23] ),
        .O(minusOp_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_3
       (.I0(\period_reg_reg_n_0_[22] ),
        .O(minusOp_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_4
       (.I0(\period_reg_reg_n_0_[21] ),
        .O(minusOp_carry__4_i_4_n_0));
  CARRY4 minusOp_carry__5
       (.CI(minusOp_carry__4_n_0),
        .CO({minusOp_carry__5_n_0,minusOp_carry__5_n_1,minusOp_carry__5_n_2,minusOp_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(p_1_in_0[4:1]),
        .O(minusOp[28:25]),
        .S({minusOp_carry__5_i_1_n_0,minusOp_carry__5_i_2_n_0,minusOp_carry__5_i_3_n_0,minusOp_carry__5_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_1
       (.I0(p_1_in_0[4]),
        .O(minusOp_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_2
       (.I0(p_1_in_0[3]),
        .O(minusOp_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_3
       (.I0(p_1_in_0[2]),
        .O(minusOp_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_4
       (.I0(p_1_in_0[1]),
        .O(minusOp_carry__5_i_4_n_0));
  CARRY4 minusOp_carry__6
       (.CI(minusOp_carry__5_n_0),
        .CO({NLW_minusOp_carry__6_CO_UNCONNECTED[3:2],minusOp_carry__6_n_2,minusOp_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_1_in_0[6:5]}),
        .O({NLW_minusOp_carry__6_O_UNCONNECTED[3],minusOp[31:29]}),
        .S({1'b0,minusOp_carry__6_i_1_n_0,minusOp_carry__6_i_2_n_0,minusOp_carry__6_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_1
       (.I0(p_1_in_0[7]),
        .O(minusOp_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_2
       (.I0(p_1_in_0[6]),
        .O(minusOp_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_3
       (.I0(p_1_in_0[5]),
        .O(minusOp_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_1
       (.I0(\period_reg_reg_n_0_[4] ),
        .O(minusOp_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_2
       (.I0(\period_reg_reg_n_0_[3] ),
        .O(minusOp_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_3
       (.I0(\period_reg_reg_n_0_[2] ),
        .O(minusOp_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_4
       (.I0(\period_reg_reg_n_0_[1] ),
        .O(minusOp_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[0]_i_1 
       (.I0(\period_reg_reg_n_0_[0] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[0]),
        .I5(s_axi_wdata[0]),
        .O(merge_bytes[0]));
  LUT6 #(
    .INIT(64'hCCAFFFAFCCA000A0)) 
    \period_reg[10]_i_1 
       (.I0(s_axi_wdata[10]),
        .I1(wdata_hold[10]),
        .I2(s_axi_wstrb[1]),
        .I3(\control_reg[0]_i_2_n_0 ),
        .I4(wstrb_hold[1]),
        .I5(\period_reg_reg_n_0_[10] ),
        .O(merge_bytes[10]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[11]_i_1 
       (.I0(\period_reg_reg_n_0_[11] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[11]),
        .I5(s_axi_wdata[11]),
        .O(merge_bytes[11]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[12]_i_1 
       (.I0(\period_reg_reg_n_0_[12] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[12]),
        .I5(s_axi_wdata[12]),
        .O(merge_bytes[12]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[13]_i_1 
       (.I0(\period_reg_reg_n_0_[13] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[13]),
        .I5(s_axi_wdata[13]),
        .O(merge_bytes[13]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[14]_i_1 
       (.I0(\period_reg_reg_n_0_[14] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[14]),
        .I5(s_axi_wdata[14]),
        .O(merge_bytes[14]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[15]_i_1 
       (.I0(\period_reg_reg_n_0_[15] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[15]),
        .I5(s_axi_wdata[15]),
        .O(merge_bytes[15]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[16]_i_1 
       (.I0(\period_reg_reg_n_0_[16] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[16]),
        .I5(s_axi_wdata[16]),
        .O(merge_bytes[16]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[17]_i_1 
       (.I0(\period_reg_reg_n_0_[17] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[17]),
        .I5(s_axi_wdata[17]),
        .O(merge_bytes[17]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[18]_i_1 
       (.I0(\period_reg_reg_n_0_[18] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[18]),
        .I5(s_axi_wdata[18]),
        .O(merge_bytes[18]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[19]_i_1 
       (.I0(\period_reg_reg_n_0_[19] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[19]),
        .I5(s_axi_wdata[19]),
        .O(merge_bytes[19]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[1]_i_1 
       (.I0(\period_reg_reg_n_0_[1] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[1]),
        .I5(s_axi_wdata[1]),
        .O(merge_bytes[1]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[20]_i_1 
       (.I0(\period_reg_reg_n_0_[20] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[20]),
        .I5(s_axi_wdata[20]),
        .O(merge_bytes[20]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[21]_i_1 
       (.I0(\period_reg_reg_n_0_[21] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[21]),
        .I5(s_axi_wdata[21]),
        .O(merge_bytes[21]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[22]_i_1 
       (.I0(\period_reg_reg_n_0_[22] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[22]),
        .I5(s_axi_wdata[22]),
        .O(merge_bytes[22]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[23]_i_1 
       (.I0(\period_reg_reg_n_0_[23] ),
        .I1(wstrb_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[2]),
        .I4(wdata_hold[23]),
        .I5(s_axi_wdata[23]),
        .O(merge_bytes[23]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[24]_i_1 
       (.I0(p_1_in_0[0]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[24]),
        .I5(s_axi_wdata[24]),
        .O(merge_bytes[24]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[25]_i_1 
       (.I0(p_1_in_0[1]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[25]),
        .I5(s_axi_wdata[25]),
        .O(merge_bytes[25]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[26]_i_1 
       (.I0(p_1_in_0[2]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[26]),
        .I5(s_axi_wdata[26]),
        .O(merge_bytes[26]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[27]_i_1 
       (.I0(p_1_in_0[3]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[27]),
        .I5(s_axi_wdata[27]),
        .O(merge_bytes[27]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[28]_i_1 
       (.I0(p_1_in_0[4]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[28]),
        .I5(s_axi_wdata[28]),
        .O(merge_bytes[28]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[29]_i_1 
       (.I0(p_1_in_0[5]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[29]),
        .I5(s_axi_wdata[29]),
        .O(merge_bytes[29]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[2]_i_1 
       (.I0(\period_reg_reg_n_0_[2] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[2]),
        .I5(s_axi_wdata[2]),
        .O(merge_bytes[2]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[30]_i_1 
       (.I0(p_1_in_0[6]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[30]),
        .I5(s_axi_wdata[30]),
        .O(merge_bytes[30]));
  LUT6 #(
    .INIT(64'h2222222222222022)) 
    \period_reg[31]_i_1 
       (.I0(\period_reg[31]_i_3_n_0 ),
        .I1(\period_reg[31]_i_4_n_0 ),
        .I2(\period_reg[31]_i_5_n_0 ),
        .I3(\period_reg[31]_i_6_n_0 ),
        .I4(\period_reg[31]_i_7_n_0 ),
        .I5(\period_reg[31]_i_8_n_0 ),
        .O(period_reg));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \period_reg[31]_i_10 
       (.I0(s_axi_awvalid),
        .I1(aw_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .O(\period_reg[31]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_11 
       (.I0(\wdata_hold[15]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[15] ),
        .I2(\wdata_hold[14]_i_1_n_0 ),
        .I3(\period_reg[31]_i_20_n_0 ),
        .I4(\period_reg_reg_n_0_[14] ),
        .O(\period_reg[31]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_12 
       (.I0(\wdata_hold[12]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[12] ),
        .I2(\wdata_hold[13]_i_1_n_0 ),
        .I3(\period_reg[31]_i_20_n_0 ),
        .I4(\period_reg_reg_n_0_[13] ),
        .O(\period_reg[31]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h1015D0D51F15DFD5)) 
    \period_reg[31]_i_13 
       (.I0(\period_reg_reg_n_0_[10] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[10]),
        .I5(s_axi_wdata[10]),
        .O(\period_reg[31]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_14 
       (.I0(\wdata_hold[25]_i_1_n_0 ),
        .I1(p_1_in_0[1]),
        .I2(\wdata_hold[24]_i_1_n_0 ),
        .I3(\period_reg[31]_i_21_n_0 ),
        .I4(p_1_in_0[0]),
        .O(\period_reg[31]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_15 
       (.I0(\wdata_hold[26]_i_1_n_0 ),
        .I1(p_1_in_0[2]),
        .I2(\wdata_hold[27]_i_1_n_0 ),
        .I3(\period_reg[31]_i_21_n_0 ),
        .I4(p_1_in_0[3]),
        .O(\period_reg[31]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_16 
       (.I0(\wdata_hold[0]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[0] ),
        .I2(\wdata_hold[3]_i_1_n_0 ),
        .I3(\tick_count[31]_i_4_n_0 ),
        .I4(\period_reg_reg_n_0_[3] ),
        .O(\period_reg[31]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_17 
       (.I0(\wdata_hold[1]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[1] ),
        .I2(p_0_in2_in),
        .I3(\tick_count[31]_i_4_n_0 ),
        .I4(\period_reg_reg_n_0_[2] ),
        .O(\period_reg[31]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_18 
       (.I0(\wdata_hold[7]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[7] ),
        .I2(\wdata_hold[6]_i_1_n_0 ),
        .I3(\tick_count[31]_i_4_n_0 ),
        .I4(\period_reg_reg_n_0_[6] ),
        .O(\period_reg[31]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \period_reg[31]_i_19 
       (.I0(\wdata_hold[4]_i_1_n_0 ),
        .I1(\period_reg_reg_n_0_[4] ),
        .I2(\wdata_hold[5]_i_1_n_0 ),
        .I3(\tick_count[31]_i_4_n_0 ),
        .I4(\period_reg_reg_n_0_[5] ),
        .O(\period_reg[31]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[31]_i_2 
       (.I0(p_1_in_0[7]),
        .I1(wstrb_hold[3]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[3]),
        .I4(wdata_hold[31]),
        .I5(s_axi_wdata[31]),
        .O(merge_bytes[31]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h54555755)) 
    \period_reg[31]_i_20 
       (.I0(wstrb_hold[1]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[1]),
        .O(\period_reg[31]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h54555755)) 
    \period_reg[31]_i_21 
       (.I0(wstrb_hold[3]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[3]),
        .O(\period_reg[31]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'h00002020000A202A)) 
    \period_reg[31]_i_3 
       (.I0(v_counter_override1),
        .I1(s_axi_awaddr[2]),
        .I2(\period_reg[31]_i_10_n_0 ),
        .I3(\awaddr_hold_reg_n_0_[4] ),
        .I4(s_axi_awaddr[3]),
        .I5(\awaddr_hold_reg_n_0_[5] ),
        .O(\period_reg[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBABBBBBBBFBBBB)) 
    \period_reg[31]_i_4 
       (.I0(\awaddr_hold[2]_i_1_n_0 ),
        .I1(\awaddr_hold_reg_n_0_[3] ),
        .I2(bvalid_i_reg_0),
        .I3(aw_pending_reg_n_0),
        .I4(s_axi_awvalid),
        .I5(s_axi_awaddr[1]),
        .O(\period_reg[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \period_reg[31]_i_5 
       (.I0(merge_bytes[30]),
        .I1(merge_bytes[31]),
        .I2(merge_bytes[28]),
        .I3(merge_bytes[29]),
        .I4(\period_reg[31]_i_11_n_0 ),
        .I5(\period_reg[31]_i_12_n_0 ),
        .O(\period_reg[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \period_reg[31]_i_6 
       (.I0(merge_bytes[9]),
        .I1(merge_bytes[8]),
        .I2(\period_reg[31]_i_13_n_0 ),
        .I3(merge_bytes[11]),
        .I4(\period_reg[31]_i_14_n_0 ),
        .I5(\period_reg[31]_i_15_n_0 ),
        .O(\period_reg[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \period_reg[31]_i_7 
       (.I0(\period_reg[31]_i_16_n_0 ),
        .I1(\period_reg[31]_i_17_n_0 ),
        .I2(merge_bytes[19]),
        .I3(merge_bytes[18]),
        .I4(merge_bytes[16]),
        .I5(merge_bytes[17]),
        .O(\period_reg[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \period_reg[31]_i_8 
       (.I0(merge_bytes[23]),
        .I1(merge_bytes[22]),
        .I2(merge_bytes[20]),
        .I3(merge_bytes[21]),
        .I4(\period_reg[31]_i_18_n_0 ),
        .I5(\period_reg[31]_i_19_n_0 ),
        .O(\period_reg[31]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0E0E0E00)) 
    \period_reg[31]_i_9 
       (.I0(w_pending_reg_n_0),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(aw_pending_reg_n_0),
        .I4(s_axi_awvalid),
        .O(v_counter_override1));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[3]_i_1 
       (.I0(\period_reg_reg_n_0_[3] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[3]),
        .I5(s_axi_wdata[3]),
        .O(merge_bytes[3]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[4]_i_1 
       (.I0(\period_reg_reg_n_0_[4] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[4]),
        .I5(s_axi_wdata[4]),
        .O(merge_bytes[4]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[5]_i_1 
       (.I0(\period_reg_reg_n_0_[5] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[5]),
        .I5(s_axi_wdata[5]),
        .O(merge_bytes[5]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[6]_i_1 
       (.I0(\period_reg_reg_n_0_[6] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[6]),
        .I5(s_axi_wdata[6]),
        .O(merge_bytes[6]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[7]_i_1 
       (.I0(\period_reg_reg_n_0_[7] ),
        .I1(wstrb_hold[0]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[0]),
        .I4(wdata_hold[7]),
        .I5(s_axi_wdata[7]),
        .O(merge_bytes[7]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[8]_i_1 
       (.I0(\period_reg_reg_n_0_[8] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[8]),
        .I5(s_axi_wdata[8]),
        .O(merge_bytes[8]));
  LUT6 #(
    .INIT(64'hEFEA2F2AE0EA202A)) 
    \period_reg[9]_i_1 
       (.I0(\period_reg_reg_n_0_[9] ),
        .I1(wstrb_hold[1]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wstrb[1]),
        .I4(wdata_hold[9]),
        .I5(s_axi_wdata[9]),
        .O(merge_bytes[9]));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[0]),
        .Q(\period_reg_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[10]),
        .Q(\period_reg_reg_n_0_[10] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[11]),
        .Q(\period_reg_reg_n_0_[11] ),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[12]),
        .Q(\period_reg_reg_n_0_[12] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[13]),
        .Q(\period_reg_reg_n_0_[13] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[14]),
        .Q(\period_reg_reg_n_0_[14] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[15]),
        .Q(\period_reg_reg_n_0_[15] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[16]),
        .Q(\period_reg_reg_n_0_[16] ),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[17]),
        .Q(\period_reg_reg_n_0_[17] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[18]),
        .Q(\period_reg_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[19]),
        .Q(\period_reg_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[1]),
        .Q(\period_reg_reg_n_0_[1] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[20]),
        .Q(\period_reg_reg_n_0_[20] ),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[21]),
        .Q(\period_reg_reg_n_0_[21] ),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[22]),
        .Q(\period_reg_reg_n_0_[22] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[23]),
        .Q(\period_reg_reg_n_0_[23] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[24]),
        .Q(p_1_in_0[0]),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[25]),
        .Q(p_1_in_0[1]),
        .S(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[26]),
        .Q(p_1_in_0[2]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[27]),
        .Q(p_1_in_0[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[28]),
        .Q(p_1_in_0[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[29]),
        .Q(p_1_in_0[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[2]),
        .Q(\period_reg_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[30]),
        .Q(p_1_in_0[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[31]),
        .Q(p_1_in_0[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[3]),
        .Q(\period_reg_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[4]),
        .Q(\period_reg_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[5]),
        .Q(\period_reg_reg_n_0_[5] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[6]),
        .Q(\period_reg_reg_n_0_[6] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[7]),
        .Q(\period_reg_reg_n_0_[7] ),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[8]),
        .Q(\period_reg_reg_n_0_[8] ),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(period_reg),
        .D(merge_bytes[9]),
        .Q(\period_reg_reg_n_0_[9] ),
        .R(p_0_in));
  CARRY4 plusOp_carry
       (.CI(1'b0),
        .CO({plusOp_carry_n_0,plusOp_carry_n_1,plusOp_carry_n_2,plusOp_carry_n_3}),
        .CYINIT(tick_count[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[4:1]),
        .S(tick_count[4:1]));
  CARRY4 plusOp_carry__0
       (.CI(plusOp_carry_n_0),
        .CO({plusOp_carry__0_n_0,plusOp_carry__0_n_1,plusOp_carry__0_n_2,plusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[8:5]),
        .S(tick_count[8:5]));
  CARRY4 plusOp_carry__1
       (.CI(plusOp_carry__0_n_0),
        .CO({plusOp_carry__1_n_0,plusOp_carry__1_n_1,plusOp_carry__1_n_2,plusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[12:9]),
        .S(tick_count[12:9]));
  CARRY4 plusOp_carry__2
       (.CI(plusOp_carry__1_n_0),
        .CO({plusOp_carry__2_n_0,plusOp_carry__2_n_1,plusOp_carry__2_n_2,plusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[16:13]),
        .S(tick_count[16:13]));
  CARRY4 plusOp_carry__3
       (.CI(plusOp_carry__2_n_0),
        .CO({plusOp_carry__3_n_0,plusOp_carry__3_n_1,plusOp_carry__3_n_2,plusOp_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[20:17]),
        .S(tick_count[20:17]));
  CARRY4 plusOp_carry__4
       (.CI(plusOp_carry__3_n_0),
        .CO({plusOp_carry__4_n_0,plusOp_carry__4_n_1,plusOp_carry__4_n_2,plusOp_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[24:21]),
        .S(tick_count[24:21]));
  CARRY4 plusOp_carry__5
       (.CI(plusOp_carry__4_n_0),
        .CO({plusOp_carry__5_n_0,plusOp_carry__5_n_1,plusOp_carry__5_n_2,plusOp_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[28:25]),
        .S(tick_count[28:25]));
  CARRY4 plusOp_carry__6
       (.CI(plusOp_carry__5_n_0),
        .CO({NLW_plusOp_carry__6_CO_UNCONNECTED[3:2],plusOp_carry__6_n_2,plusOp_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_plusOp_carry__6_O_UNCONNECTED[3],plusOp[31:29]}),
        .S({1'b0,tick_count[31:29]}));
  LUT2 #(
    .INIT(4'h2)) 
    \rdata_i[0]_i_1 
       (.I0(\rdata_i[0]_i_2_n_0 ),
        .I1(s_axi_araddr[3]),
        .O(p_1_in[0]));
  LUT6 #(
    .INIT(64'h0000F0CC00FFAAF0)) 
    \rdata_i[0]_i_2 
       (.I0(\period_reg_reg_n_0_[0] ),
        .I1(Q[0]),
        .I2(\control_reg_reg[0]_0 ),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .I5(s_axi_araddr[0]),
        .O(\rdata_i[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[10]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[10] ),
        .O(p_1_in[10]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[11]_i_1 
       (.I0(\period_reg_reg_n_0_[11] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[11]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[12]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[12] ),
        .O(p_1_in[12]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[13]_i_1 
       (.I0(\period_reg_reg_n_0_[13] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[13]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[14]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[14] ),
        .O(p_1_in[14]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[15]_i_1 
       (.I0(\period_reg_reg_n_0_[15] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[16]_i_1 
       (.I0(\period_reg_reg_n_0_[16] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[16]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[17]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[17] ),
        .O(p_1_in[17]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[18]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[18] ),
        .O(p_1_in[18]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[19]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[19] ),
        .O(p_1_in[19]));
  LUT6 #(
    .INIT(64'h00000000BBE288E2)) 
    \rdata_i[1]_i_1 
       (.I0(\control_reg_reg[1]_0 ),
        .I1(s_axi_araddr[0]),
        .I2(Q[1]),
        .I3(s_axi_araddr[1]),
        .I4(\period_reg_reg_n_0_[1] ),
        .I5(\rdata_i[2]_i_2_n_0 ),
        .O(p_1_in[1]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[20]_i_1 
       (.I0(\period_reg_reg_n_0_[20] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[20]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[21]_i_1 
       (.I0(\period_reg_reg_n_0_[21] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[21]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[22]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(\period_reg_reg_n_0_[22] ),
        .O(p_1_in[22]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[23]_i_1 
       (.I0(\period_reg_reg_n_0_[23] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[23]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[24]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(p_1_in_0[0]),
        .O(p_1_in[24]));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[25]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(p_1_in_0[1]),
        .O(p_1_in[25]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[26]_i_1 
       (.I0(p_1_in_0[2]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[26]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[27]_i_1 
       (.I0(p_1_in_0[3]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[27]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[28]_i_1 
       (.I0(p_1_in_0[4]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[28]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[29]_i_1 
       (.I0(p_1_in_0[5]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[29]));
  LUT6 #(
    .INIT(64'h0A0F0C000A000C00)) 
    \rdata_i[2]_i_1 
       (.I0(debug_tick),
        .I1(\period_reg_reg_n_0_[2] ),
        .I2(\rdata_i[2]_i_2_n_0 ),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[2]),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \rdata_i[2]_i_2 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[3]),
        .O(\rdata_i[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00060002)) 
    \rdata_i[30]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .I4(p_1_in_0[6]),
        .O(p_1_in[30]));
  LUT2 #(
    .INIT(4'h2)) 
    \rdata_i[31]_i_1 
       (.I0(s_axi_arvalid),
        .I1(rvalid_i_reg_0),
        .O(\rdata_i[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[31]_i_2 
       (.I0(p_1_in_0[7]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[31]));
  LUT6 #(
    .INIT(64'h0003020000000200)) 
    \rdata_i[3]_i_1 
       (.I0(\period_reg_reg_n_0_[3] ),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[3]),
        .O(p_1_in[3]));
  LUT6 #(
    .INIT(64'h0003020000000200)) 
    \rdata_i[4]_i_1 
       (.I0(\period_reg_reg_n_0_[4] ),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[4]),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'h0003020000000200)) 
    \rdata_i[5]_i_1 
       (.I0(\period_reg_reg_n_0_[5] ),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[5]),
        .O(p_1_in[5]));
  LUT6 #(
    .INIT(64'h0003020000000200)) 
    \rdata_i[6]_i_1 
       (.I0(\period_reg_reg_n_0_[6] ),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[6]),
        .O(p_1_in[6]));
  LUT6 #(
    .INIT(64'h0003020000000200)) 
    \rdata_i[7]_i_1 
       (.I0(\period_reg_reg_n_0_[7] ),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[7]),
        .O(p_1_in[7]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[8]_i_1 
       (.I0(\period_reg_reg_n_0_[8] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[8]));
  LUT5 #(
    .INIT(32'h00000200)) 
    \rdata_i[9]_i_1 
       (.I0(\period_reg_reg_n_0_[9] ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(p_1_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[0] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[0]),
        .Q(s_axi_rdata[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[10] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[10]),
        .Q(s_axi_rdata[10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[11] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[11]),
        .Q(s_axi_rdata[11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[12] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[12]),
        .Q(s_axi_rdata[12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[13] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[13]),
        .Q(s_axi_rdata[13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[14] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[14]),
        .Q(s_axi_rdata[14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[15] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[15]),
        .Q(s_axi_rdata[15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[16] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[16]),
        .Q(s_axi_rdata[16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[17] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[17]),
        .Q(s_axi_rdata[17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[18] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[18]),
        .Q(s_axi_rdata[18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[19] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[19]),
        .Q(s_axi_rdata[19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[1] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[1]),
        .Q(s_axi_rdata[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[20] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[20]),
        .Q(s_axi_rdata[20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[21] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[21]),
        .Q(s_axi_rdata[21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[22] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[22]),
        .Q(s_axi_rdata[22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[23] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[23]),
        .Q(s_axi_rdata[23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[24] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[24]),
        .Q(s_axi_rdata[24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[25] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[25]),
        .Q(s_axi_rdata[25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[26] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[26]),
        .Q(s_axi_rdata[26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[27] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[27]),
        .Q(s_axi_rdata[27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[28] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[28]),
        .Q(s_axi_rdata[28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[29] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[29]),
        .Q(s_axi_rdata[29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[2] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[2]),
        .Q(s_axi_rdata[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[30] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[30]),
        .Q(s_axi_rdata[30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[31] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[31]),
        .Q(s_axi_rdata[31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[3] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[3]),
        .Q(s_axi_rdata[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[4] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[4]),
        .Q(s_axi_rdata[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[5] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[5]),
        .Q(s_axi_rdata[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[6] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[6]),
        .Q(s_axi_rdata[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[7] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[7]),
        .Q(s_axi_rdata[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[8] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[8]),
        .Q(s_axi_rdata[8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_i_reg[9] 
       (.C(s_axi_aclk),
        .CE(\rdata_i[31]_i_1_n_0 ),
        .D(p_1_in[9]),
        .Q(s_axi_rdata[9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h3A)) 
    rvalid_i_i_1
       (.I0(s_axi_arvalid),
        .I1(s_axi_rready),
        .I2(rvalid_i_reg_0),
        .O(rvalid_i_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rvalid_i_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(rvalid_i_i_1_n_0),
        .Q(rvalid_i_reg_0),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s_axi_arready_INST_0
       (.I0(rvalid_i_reg_0),
        .O(s_axi_arready));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s_axi_awready_INST_0
       (.I0(bvalid_i_reg_0),
        .I1(aw_pending_reg_n_0),
        .O(s_axi_awready));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s_axi_wready_INST_0
       (.I0(w_pending_reg_n_0),
        .I1(bvalid_i_reg_0),
        .O(s_axi_wready));
  CARRY4 tick1_carry
       (.CI(1'b0),
        .CO({tick1_carry_n_0,tick1_carry_n_1,tick1_carry_n_2,tick1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_tick1_carry_O_UNCONNECTED[3:0]),
        .S({tick1_carry_i_1_n_0,tick1_carry_i_2_n_0,tick1_carry_i_3_n_0,tick1_carry_i_4_n_0}));
  CARRY4 tick1_carry__0
       (.CI(tick1_carry_n_0),
        .CO({tick1_carry__0_n_0,tick1_carry__0_n_1,tick1_carry__0_n_2,tick1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_tick1_carry__0_O_UNCONNECTED[3:0]),
        .S({tick1_carry__0_i_1_n_0,tick1_carry__0_i_2_n_0,tick1_carry__0_i_3_n_0,tick1_carry__0_i_4_n_0}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__0_i_1
       (.I0(tick_count[23]),
        .I1(minusOp[23]),
        .I2(tick_count[21]),
        .I3(minusOp[21]),
        .I4(minusOp[22]),
        .I5(tick_count[22]),
        .O(tick1_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__0_i_2
       (.I0(tick_count[20]),
        .I1(minusOp[20]),
        .I2(tick_count[18]),
        .I3(minusOp[18]),
        .I4(minusOp[19]),
        .I5(tick_count[19]),
        .O(tick1_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__0_i_3
       (.I0(tick_count[17]),
        .I1(minusOp[17]),
        .I2(tick_count[15]),
        .I3(minusOp[15]),
        .I4(minusOp[16]),
        .I5(tick_count[16]),
        .O(tick1_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__0_i_4
       (.I0(tick_count[12]),
        .I1(minusOp[12]),
        .I2(tick_count[13]),
        .I3(minusOp[13]),
        .I4(minusOp[14]),
        .I5(tick_count[14]),
        .O(tick1_carry__0_i_4_n_0));
  CARRY4 tick1_carry__1
       (.CI(tick1_carry__0_n_0),
        .CO({NLW_tick1_carry__1_CO_UNCONNECTED[3],tick1__10,tick1_carry__1_n_2,tick1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_tick1_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,tick1_carry__1_i_1_n_0,tick1_carry__1_i_2_n_0,tick1_carry__1_i_3_n_0}));
  LUT4 #(
    .INIT(16'h9009)) 
    tick1_carry__1_i_1
       (.I0(minusOp[31]),
        .I1(tick_count[31]),
        .I2(minusOp[30]),
        .I3(tick_count[30]),
        .O(tick1_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__1_i_2
       (.I0(tick_count[27]),
        .I1(minusOp[27]),
        .I2(tick_count[28]),
        .I3(minusOp[28]),
        .I4(minusOp[29]),
        .I5(tick_count[29]),
        .O(tick1_carry__1_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry__1_i_3
       (.I0(tick_count[24]),
        .I1(minusOp[24]),
        .I2(tick_count[25]),
        .I3(minusOp[25]),
        .I4(minusOp[26]),
        .I5(tick_count[26]),
        .O(tick1_carry__1_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry_i_1
       (.I0(tick_count[9]),
        .I1(minusOp[9]),
        .I2(tick_count[10]),
        .I3(minusOp[10]),
        .I4(minusOp[11]),
        .I5(tick_count[11]),
        .O(tick1_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry_i_2
       (.I0(tick_count[6]),
        .I1(minusOp[6]),
        .I2(tick_count[7]),
        .I3(minusOp[7]),
        .I4(minusOp[8]),
        .I5(tick_count[8]),
        .O(tick1_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    tick1_carry_i_3
       (.I0(tick_count[3]),
        .I1(minusOp[3]),
        .I2(tick_count[4]),
        .I3(minusOp[4]),
        .I4(minusOp[5]),
        .I5(tick_count[5]),
        .O(tick1_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6006000000006006)) 
    tick1_carry_i_4
       (.I0(\period_reg_reg_n_0_[0] ),
        .I1(tick_count[0]),
        .I2(tick_count[2]),
        .I3(minusOp[2]),
        .I4(tick_count[1]),
        .I5(minusOp[1]),
        .O(tick1_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000055551151)) 
    \tick_count[0]_i_1 
       (.I0(tick_count[0]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[0]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[10]_i_1 
       (.I0(plusOp[10]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[10]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[11]_i_1 
       (.I0(plusOp[11]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[11]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[12]_i_1 
       (.I0(plusOp[12]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[12]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[13]_i_1 
       (.I0(plusOp[13]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[13]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[14]_i_1 
       (.I0(plusOp[14]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[14]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[15]_i_1 
       (.I0(plusOp[15]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[15]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[16]_i_1 
       (.I0(plusOp[16]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[16]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[17]_i_1 
       (.I0(plusOp[17]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[17]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[18]_i_1 
       (.I0(plusOp[18]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[18]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[19]_i_1 
       (.I0(plusOp[19]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[19]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[1]_i_1 
       (.I0(plusOp[1]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[1]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[20]_i_1 
       (.I0(plusOp[20]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[20]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[21]_i_1 
       (.I0(plusOp[21]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[21]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[22]_i_1 
       (.I0(plusOp[22]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[22]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[23]_i_1 
       (.I0(plusOp[23]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[23]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[24]_i_1 
       (.I0(plusOp[24]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[24]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[25]_i_1 
       (.I0(plusOp[25]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[25]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[26]_i_1 
       (.I0(plusOp[26]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[26]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[27]_i_1 
       (.I0(plusOp[27]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[27]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[28]_i_1 
       (.I0(plusOp[28]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[28]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[29]_i_1 
       (.I0(plusOp[29]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[29]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[2]_i_1 
       (.I0(plusOp[2]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[2]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[30]_i_1 
       (.I0(plusOp[30]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[30]));
  LUT5 #(
    .INIT(32'h000DFFFF)) 
    \tick_count[31]_i_1 
       (.I0(\control_reg_reg[0]_0 ),
        .I1(\count_reg[7]_i_5_n_0 ),
        .I2(period_reg),
        .I3(\count_reg[7]_i_6_n_0 ),
        .I4(s_axi_aresetn),
        .O(\tick_count[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFDFD5)) 
    \tick_count[31]_i_2 
       (.I0(\count_reg[7]_i_6_n_0 ),
        .I1(wdata_hold[2]),
        .I2(\control_reg[0]_i_2_n_0 ),
        .I3(s_axi_wdata[2]),
        .I4(\awaddr_hold[2]_i_1_n_0 ),
        .O(\tick_count[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[31]_i_3 
       (.I0(plusOp[31]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[31]));
  LUT5 #(
    .INIT(32'h54555755)) 
    \tick_count[31]_i_4 
       (.I0(wstrb_hold[0]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .O(\tick_count[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[3]_i_1 
       (.I0(plusOp[3]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[3]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[4]_i_1 
       (.I0(plusOp[4]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[4]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[5]_i_1 
       (.I0(plusOp[5]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[5]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[6]_i_1 
       (.I0(plusOp[6]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[6]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[7]_i_1 
       (.I0(plusOp[7]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[7]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[8]_i_1 
       (.I0(plusOp[8]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[8]));
  LUT6 #(
    .INIT(64'h00000000AAAA22A2)) 
    \tick_count[9]_i_1 
       (.I0(plusOp[9]),
        .I1(\period_reg[31]_i_3_n_0 ),
        .I2(\tick_count[31]_i_4_n_0 ),
        .I3(\awaddr_hold[2]_i_1_n_0 ),
        .I4(\awaddr_hold[3]_i_1_n_0 ),
        .I5(period_reg),
        .O(p_2_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[0]),
        .Q(tick_count[0]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[10]),
        .Q(tick_count[10]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[11]),
        .Q(tick_count[11]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[12]),
        .Q(tick_count[12]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[13]),
        .Q(tick_count[13]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[14]),
        .Q(tick_count[14]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[15]),
        .Q(tick_count[15]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[16]),
        .Q(tick_count[16]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[17]),
        .Q(tick_count[17]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[18]),
        .Q(tick_count[18]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[19]),
        .Q(tick_count[19]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[1]),
        .Q(tick_count[1]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[20]),
        .Q(tick_count[20]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[21]),
        .Q(tick_count[21]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[22]),
        .Q(tick_count[22]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[23]),
        .Q(tick_count[23]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[24]),
        .Q(tick_count[24]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[25]),
        .Q(tick_count[25]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[26] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[26]),
        .Q(tick_count[26]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[27] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[27]),
        .Q(tick_count[27]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[28] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[28]),
        .Q(tick_count[28]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[29] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[29]),
        .Q(tick_count[29]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[2]),
        .Q(tick_count[2]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[30] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[30]),
        .Q(tick_count[30]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[31] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[31]),
        .Q(tick_count[31]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[3]),
        .Q(tick_count[3]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[4]),
        .Q(tick_count[4]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[5]),
        .Q(tick_count[5]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[6]),
        .Q(tick_count[6]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[7]),
        .Q(tick_count[7]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[8]),
        .Q(tick_count[8]),
        .R(\tick_count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(\tick_count[31]_i_2_n_0 ),
        .D(p_2_in[9]),
        .Q(tick_count[9]),
        .R(\tick_count[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00080000)) 
    tick_pulse_i_1
       (.I0(\control_reg_reg[0]_0 ),
        .I1(\count_reg[7]_i_5_n_0 ),
        .I2(period_reg),
        .I3(\count_reg[7]_i_6_n_0 ),
        .I4(s_axi_aresetn),
        .O(tick_pulse_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    tick_pulse_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(tick_pulse_i_1_n_0),
        .Q(debug_tick),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h88008800880088A8)) 
    w_pending_i_1
       (.I0(s_axi_aresetn),
        .I1(w_pending_reg_n_0),
        .I2(s_axi_wvalid),
        .I3(bvalid_i_reg_0),
        .I4(aw_pending_reg_n_0),
        .I5(s_axi_awvalid),
        .O(w_pending_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    w_pending_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(w_pending_i_1_n_0),
        .Q(w_pending_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[0]_i_1 
       (.I0(wdata_hold[0]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[0]),
        .O(\wdata_hold[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \wdata_hold[10]_i_1 
       (.I0(s_axi_wdata[10]),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(w_pending_reg_n_0),
        .I4(wdata_hold[10]),
        .O(\wdata_hold[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[11]_i_1 
       (.I0(wdata_hold[11]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[11]),
        .O(\wdata_hold[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[12]_i_1 
       (.I0(wdata_hold[12]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[12]),
        .O(\wdata_hold[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[13]_i_1 
       (.I0(wdata_hold[13]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[13]),
        .O(\wdata_hold[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[14]_i_1 
       (.I0(wdata_hold[14]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[14]),
        .O(\wdata_hold[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[15]_i_1 
       (.I0(wdata_hold[15]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[15]),
        .O(\wdata_hold[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[16]_i_1 
       (.I0(wdata_hold[16]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[16]),
        .O(\wdata_hold[16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[17]_i_1 
       (.I0(wdata_hold[17]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[17]),
        .O(\wdata_hold[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[18]_i_1 
       (.I0(wdata_hold[18]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[18]),
        .O(\wdata_hold[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[19]_i_1 
       (.I0(wdata_hold[19]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[19]),
        .O(\wdata_hold[19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[1]_i_1 
       (.I0(wdata_hold[1]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[1]),
        .O(\wdata_hold[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[20]_i_1 
       (.I0(wdata_hold[20]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[20]),
        .O(\wdata_hold[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[21]_i_1 
       (.I0(wdata_hold[21]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[21]),
        .O(\wdata_hold[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[22]_i_1 
       (.I0(wdata_hold[22]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[22]),
        .O(\wdata_hold[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[23]_i_1 
       (.I0(wdata_hold[23]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[23]),
        .O(\wdata_hold[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[24]_i_1 
       (.I0(wdata_hold[24]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[24]),
        .O(\wdata_hold[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[25]_i_1 
       (.I0(wdata_hold[25]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[25]),
        .O(\wdata_hold[25]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[26]_i_1 
       (.I0(wdata_hold[26]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[26]),
        .O(\wdata_hold[26]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[27]_i_1 
       (.I0(wdata_hold[27]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[27]),
        .O(\wdata_hold[27]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[28]_i_1 
       (.I0(wdata_hold[28]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[28]),
        .O(\wdata_hold[28]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[29]_i_1 
       (.I0(wdata_hold[29]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[29]),
        .O(\wdata_hold[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[2]_i_1 
       (.I0(wdata_hold[2]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[2]),
        .O(p_0_in2_in));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[30]_i_1 
       (.I0(wdata_hold[30]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[30]),
        .O(\wdata_hold[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[31]_i_1 
       (.I0(wdata_hold[31]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[31]),
        .O(\wdata_hold[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[3]_i_1 
       (.I0(wdata_hold[3]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[3]),
        .O(\wdata_hold[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[4]_i_1 
       (.I0(wdata_hold[4]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[4]),
        .O(\wdata_hold[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[5]_i_1 
       (.I0(wdata_hold[5]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[5]),
        .O(\wdata_hold[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[6]_i_1 
       (.I0(wdata_hold[6]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[6]),
        .O(\wdata_hold[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[7]_i_1 
       (.I0(wdata_hold[7]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[7]),
        .O(\wdata_hold[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[8]_i_1 
       (.I0(wdata_hold[8]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[8]),
        .O(\wdata_hold[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hABAAA8AA)) 
    \wdata_hold[9]_i_1 
       (.I0(wdata_hold[9]),
        .I1(w_pending_reg_n_0),
        .I2(bvalid_i_reg_0),
        .I3(s_axi_wvalid),
        .I4(s_axi_wdata[9]),
        .O(\wdata_hold[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[0]_i_1_n_0 ),
        .Q(wdata_hold[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[10] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[10]_i_1_n_0 ),
        .Q(wdata_hold[10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[11] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[11]_i_1_n_0 ),
        .Q(wdata_hold[11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[12] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[12]_i_1_n_0 ),
        .Q(wdata_hold[12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[13] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[13]_i_1_n_0 ),
        .Q(wdata_hold[13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[14] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[14]_i_1_n_0 ),
        .Q(wdata_hold[14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[15] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[15]_i_1_n_0 ),
        .Q(wdata_hold[15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[16] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[16]_i_1_n_0 ),
        .Q(wdata_hold[16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[17] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[17]_i_1_n_0 ),
        .Q(wdata_hold[17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[18] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[18]_i_1_n_0 ),
        .Q(wdata_hold[18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[19] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[19]_i_1_n_0 ),
        .Q(wdata_hold[19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[1]_i_1_n_0 ),
        .Q(wdata_hold[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[20] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[20]_i_1_n_0 ),
        .Q(wdata_hold[20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[21] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[21]_i_1_n_0 ),
        .Q(wdata_hold[21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[22] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[22]_i_1_n_0 ),
        .Q(wdata_hold[22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[23] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[23]_i_1_n_0 ),
        .Q(wdata_hold[23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[24] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[24]_i_1_n_0 ),
        .Q(wdata_hold[24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[25] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[25]_i_1_n_0 ),
        .Q(wdata_hold[25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[26] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[26]_i_1_n_0 ),
        .Q(wdata_hold[26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[27] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[27]_i_1_n_0 ),
        .Q(wdata_hold[27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[28] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[28]_i_1_n_0 ),
        .Q(wdata_hold[28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[29] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[29]_i_1_n_0 ),
        .Q(wdata_hold[29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(p_0_in2_in),
        .Q(wdata_hold[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[30] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[30]_i_1_n_0 ),
        .Q(wdata_hold[30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[31] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[31]_i_1_n_0 ),
        .Q(wdata_hold[31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[3]_i_1_n_0 ),
        .Q(wdata_hold[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[4]_i_1_n_0 ),
        .Q(wdata_hold[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[5] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[5]_i_1_n_0 ),
        .Q(wdata_hold[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[6] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[6]_i_1_n_0 ),
        .Q(wdata_hold[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[7] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[7]_i_1_n_0 ),
        .Q(wdata_hold[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[8] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[8]_i_1_n_0 ),
        .Q(wdata_hold[8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_hold_reg[9] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wdata_hold[9]_i_1_n_0 ),
        .Q(wdata_hold[9]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \wstrb_hold[0]_i_1 
       (.I0(s_axi_wstrb[0]),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(w_pending_reg_n_0),
        .I4(wstrb_hold[0]),
        .O(\wstrb_hold[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \wstrb_hold[1]_i_1 
       (.I0(s_axi_wstrb[1]),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(w_pending_reg_n_0),
        .I4(wstrb_hold[1]),
        .O(\wstrb_hold[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \wstrb_hold[2]_i_1 
       (.I0(s_axi_wstrb[2]),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(w_pending_reg_n_0),
        .I4(wstrb_hold[2]),
        .O(\wstrb_hold[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \wstrb_hold[3]_i_1 
       (.I0(s_axi_wstrb[3]),
        .I1(s_axi_wvalid),
        .I2(bvalid_i_reg_0),
        .I3(w_pending_reg_n_0),
        .I4(wstrb_hold[3]),
        .O(\wstrb_hold[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_hold_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wstrb_hold[0]_i_1_n_0 ),
        .Q(wstrb_hold[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_hold_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wstrb_hold[1]_i_1_n_0 ),
        .Q(wstrb_hold[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wstrb_hold[2]_i_1_n_0 ),
        .Q(wstrb_hold[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\wstrb_hold[3]_i_1_n_0 ),
        .Q(wstrb_hold[3]),
        .R(p_0_in));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
