-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (lin64) Build 2405991 Thu Dec  6 23:36:41 MST 2018
-- Date        : Mon Dec  7 15:22:30 2026
-- Host        : sebastian-pinto running 64-bit Ubuntu 22.04.5 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /home/sebastian/Documentos/especializacion_embebidos/CLP/CLP/axi_counter/vivado_counter_axi/contador_axi.srcs/sources_1/bd/system_bd/ip/system_bd_counter_axi_lite_0_0/system_bd_counter_axi_lite_0_0_sim_netlist.vhdl
-- Design      : system_bd_counter_axi_lite_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bd_counter_axi_lite_0_0_counter_axi_lite is
  port (
    \control_reg_reg[0]_0\ : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \control_reg_reg[1]_0\ : out STD_LOGIC;
    rvalid_i_reg_0 : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bvalid_i_reg_0 : out STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    debug_tick : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bready : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_bd_counter_axi_lite_0_0_counter_axi_lite : entity is "counter_axi_lite";
end system_bd_counter_axi_lite_0_0_counter_axi_lite;

architecture STRUCTURE of system_bd_counter_axi_lite_0_0_counter_axi_lite is
  signal \^q\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal aw_pending_i_1_n_0 : STD_LOGIC;
  signal aw_pending_reg_n_0 : STD_LOGIC;
  signal \awaddr_hold[2]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold[3]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold[4]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold[5]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_hold_reg_n_0_[2]\ : STD_LOGIC;
  signal \awaddr_hold_reg_n_0_[3]\ : STD_LOGIC;
  signal \awaddr_hold_reg_n_0_[4]\ : STD_LOGIC;
  signal \awaddr_hold_reg_n_0_[5]\ : STD_LOGIC;
  signal bvalid_i_i_2_n_0 : STD_LOGIC;
  signal \^bvalid_i_reg_0\ : STD_LOGIC;
  signal control_reg : STD_LOGIC;
  signal \control_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \control_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \control_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \^control_reg_reg[0]_0\ : STD_LOGIC;
  signal \^control_reg_reg[1]_0\ : STD_LOGIC;
  signal \count_reg0_carry__0_n_2\ : STD_LOGIC;
  signal \count_reg0_carry__0_n_3\ : STD_LOGIC;
  signal \count_reg0_carry__0_n_5\ : STD_LOGIC;
  signal \count_reg0_carry__0_n_6\ : STD_LOGIC;
  signal \count_reg0_carry__0_n_7\ : STD_LOGIC;
  signal \count_reg0_carry_i_1__0_n_0\ : STD_LOGIC;
  signal count_reg0_carry_i_1_n_0 : STD_LOGIC;
  signal \count_reg0_carry_i_2__0_n_0\ : STD_LOGIC;
  signal count_reg0_carry_i_2_n_0 : STD_LOGIC;
  signal \count_reg0_carry_i_3__0_n_0\ : STD_LOGIC;
  signal count_reg0_carry_i_3_n_0 : STD_LOGIC;
  signal count_reg0_carry_i_4_n_0 : STD_LOGIC;
  signal count_reg0_carry_n_0 : STD_LOGIC;
  signal count_reg0_carry_n_1 : STD_LOGIC;
  signal count_reg0_carry_n_2 : STD_LOGIC;
  signal count_reg0_carry_n_3 : STD_LOGIC;
  signal count_reg0_carry_n_4 : STD_LOGIC;
  signal count_reg0_carry_n_5 : STD_LOGIC;
  signal count_reg0_carry_n_6 : STD_LOGIC;
  signal count_reg0_carry_n_7 : STD_LOGIC;
  signal \count_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[2]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[5]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[6]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_10_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_11_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_12_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_13_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_14_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_15_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_4_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_5_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_6_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_7_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_8_n_0\ : STD_LOGIC;
  signal \count_reg[7]_i_9_n_0\ : STD_LOGIC;
  signal \^debug_tick\ : STD_LOGIC;
  signal merge_bytes : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal minusOp : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \minusOp_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_n_1\ : STD_LOGIC;
  signal \minusOp_carry__0_n_2\ : STD_LOGIC;
  signal \minusOp_carry__0_n_3\ : STD_LOGIC;
  signal \minusOp_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_n_1\ : STD_LOGIC;
  signal \minusOp_carry__1_n_2\ : STD_LOGIC;
  signal \minusOp_carry__1_n_3\ : STD_LOGIC;
  signal \minusOp_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_n_1\ : STD_LOGIC;
  signal \minusOp_carry__2_n_2\ : STD_LOGIC;
  signal \minusOp_carry__2_n_3\ : STD_LOGIC;
  signal \minusOp_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_n_1\ : STD_LOGIC;
  signal \minusOp_carry__3_n_2\ : STD_LOGIC;
  signal \minusOp_carry__3_n_3\ : STD_LOGIC;
  signal \minusOp_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_n_1\ : STD_LOGIC;
  signal \minusOp_carry__4_n_2\ : STD_LOGIC;
  signal \minusOp_carry__4_n_3\ : STD_LOGIC;
  signal \minusOp_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_n_1\ : STD_LOGIC;
  signal \minusOp_carry__5_n_2\ : STD_LOGIC;
  signal \minusOp_carry__5_n_3\ : STD_LOGIC;
  signal \minusOp_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_n_2\ : STD_LOGIC;
  signal \minusOp_carry__6_n_3\ : STD_LOGIC;
  signal minusOp_carry_i_1_n_0 : STD_LOGIC;
  signal minusOp_carry_i_2_n_0 : STD_LOGIC;
  signal minusOp_carry_i_3_n_0 : STD_LOGIC;
  signal minusOp_carry_i_4_n_0 : STD_LOGIC;
  signal minusOp_carry_n_0 : STD_LOGIC;
  signal minusOp_carry_n_1 : STD_LOGIC;
  signal minusOp_carry_n_2 : STD_LOGIC;
  signal minusOp_carry_n_3 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_0_in2_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_1_in_0 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_2_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal period_reg : STD_LOGIC;
  signal \period_reg[31]_i_10_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_11_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_12_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_13_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_14_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_15_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_16_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_17_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_18_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_19_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_20_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_21_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_3_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_4_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_5_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_6_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_7_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_8_n_0\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[10]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[11]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[12]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[13]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[14]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[15]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[16]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[17]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[18]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[19]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[1]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[20]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[21]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[22]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[23]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[2]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[3]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[4]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[5]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[6]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[7]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[8]\ : STD_LOGIC;
  signal \period_reg_reg_n_0_[9]\ : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \plusOp_carry__0_n_0\ : STD_LOGIC;
  signal \plusOp_carry__0_n_1\ : STD_LOGIC;
  signal \plusOp_carry__0_n_2\ : STD_LOGIC;
  signal \plusOp_carry__0_n_3\ : STD_LOGIC;
  signal \plusOp_carry__1_n_0\ : STD_LOGIC;
  signal \plusOp_carry__1_n_1\ : STD_LOGIC;
  signal \plusOp_carry__1_n_2\ : STD_LOGIC;
  signal \plusOp_carry__1_n_3\ : STD_LOGIC;
  signal \plusOp_carry__2_n_0\ : STD_LOGIC;
  signal \plusOp_carry__2_n_1\ : STD_LOGIC;
  signal \plusOp_carry__2_n_2\ : STD_LOGIC;
  signal \plusOp_carry__2_n_3\ : STD_LOGIC;
  signal \plusOp_carry__3_n_0\ : STD_LOGIC;
  signal \plusOp_carry__3_n_1\ : STD_LOGIC;
  signal \plusOp_carry__3_n_2\ : STD_LOGIC;
  signal \plusOp_carry__3_n_3\ : STD_LOGIC;
  signal \plusOp_carry__4_n_0\ : STD_LOGIC;
  signal \plusOp_carry__4_n_1\ : STD_LOGIC;
  signal \plusOp_carry__4_n_2\ : STD_LOGIC;
  signal \plusOp_carry__4_n_3\ : STD_LOGIC;
  signal \plusOp_carry__5_n_0\ : STD_LOGIC;
  signal \plusOp_carry__5_n_1\ : STD_LOGIC;
  signal \plusOp_carry__5_n_2\ : STD_LOGIC;
  signal \plusOp_carry__5_n_3\ : STD_LOGIC;
  signal \plusOp_carry__6_n_2\ : STD_LOGIC;
  signal \plusOp_carry__6_n_3\ : STD_LOGIC;
  signal plusOp_carry_n_0 : STD_LOGIC;
  signal plusOp_carry_n_1 : STD_LOGIC;
  signal plusOp_carry_n_2 : STD_LOGIC;
  signal plusOp_carry_n_3 : STD_LOGIC;
  signal \rdata_i[0]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_i[2]_i_2_n_0\ : STD_LOGIC;
  signal \rdata_i[31]_i_1_n_0\ : STD_LOGIC;
  signal rvalid_i_i_1_n_0 : STD_LOGIC;
  signal \^rvalid_i_reg_0\ : STD_LOGIC;
  signal \tick1__10\ : STD_LOGIC;
  signal \tick1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \tick1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \tick1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \tick1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \tick1_carry__0_n_0\ : STD_LOGIC;
  signal \tick1_carry__0_n_1\ : STD_LOGIC;
  signal \tick1_carry__0_n_2\ : STD_LOGIC;
  signal \tick1_carry__0_n_3\ : STD_LOGIC;
  signal \tick1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \tick1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \tick1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \tick1_carry__1_n_2\ : STD_LOGIC;
  signal \tick1_carry__1_n_3\ : STD_LOGIC;
  signal tick1_carry_i_1_n_0 : STD_LOGIC;
  signal tick1_carry_i_2_n_0 : STD_LOGIC;
  signal tick1_carry_i_3_n_0 : STD_LOGIC;
  signal tick1_carry_i_4_n_0 : STD_LOGIC;
  signal tick1_carry_n_0 : STD_LOGIC;
  signal tick1_carry_n_1 : STD_LOGIC;
  signal tick1_carry_n_2 : STD_LOGIC;
  signal tick1_carry_n_3 : STD_LOGIC;
  signal tick_count : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \tick_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \tick_count[31]_i_2_n_0\ : STD_LOGIC;
  signal \tick_count[31]_i_4_n_0\ : STD_LOGIC;
  signal tick_pulse_i_1_n_0 : STD_LOGIC;
  signal v_counter_override1 : STD_LOGIC;
  signal w_pending_i_1_n_0 : STD_LOGIC;
  signal w_pending_reg_n_0 : STD_LOGIC;
  signal wdata_hold : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \wdata_hold[0]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[10]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[11]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[12]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[13]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[14]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[15]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[16]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[17]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[18]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[19]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[1]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[20]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[21]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[22]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[23]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[24]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[25]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[26]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[27]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[28]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[29]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[30]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[31]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[3]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[4]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[5]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[6]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[7]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[8]_i_1_n_0\ : STD_LOGIC;
  signal \wdata_hold[9]_i_1_n_0\ : STD_LOGIC;
  signal wstrb_hold : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \wstrb_hold[0]_i_1_n_0\ : STD_LOGIC;
  signal \wstrb_hold[1]_i_1_n_0\ : STD_LOGIC;
  signal \wstrb_hold[2]_i_1_n_0\ : STD_LOGIC;
  signal \wstrb_hold[3]_i_1_n_0\ : STD_LOGIC;
  signal \NLW_count_reg0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_count_reg0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_minusOp_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_minusOp_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_plusOp_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_tick1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tick1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tick1_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tick1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \awaddr_hold[5]_i_1\ : label is "soft_lutpair4";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of count_reg0_carry : label is "{SYNTH-8 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \count_reg0_carry__0\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute SOFT_HLUTNM of \period_reg[31]_i_10\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \period_reg[31]_i_20\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \period_reg[31]_i_21\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \period_reg[31]_i_9\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rdata_i[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rdata_i[2]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of rvalid_i_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of s_axi_arready_INST_0 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of s_axi_awready_INST_0 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of s_axi_wready_INST_0 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \wdata_hold[24]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \wstrb_hold[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \wstrb_hold[3]_i_1\ : label is "soft_lutpair1";
begin
  Q(7 downto 0) <= \^q\(7 downto 0);
  bvalid_i_reg_0 <= \^bvalid_i_reg_0\;
  \control_reg_reg[0]_0\ <= \^control_reg_reg[0]_0\;
  \control_reg_reg[1]_0\ <= \^control_reg_reg[1]_0\;
  debug_tick <= \^debug_tick\;
  rvalid_i_reg_0 <= \^rvalid_i_reg_0\;
aw_pending_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA020002AA020000"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => w_pending_reg_n_0,
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => aw_pending_reg_n_0,
      I5 => s_axi_awvalid,
      O => aw_pending_i_1_n_0
    );
aw_pending_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => aw_pending_i_1_n_0,
      Q => aw_pending_reg_n_0,
      R => '0'
    );
\awaddr_hold[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awvalid,
      I2 => aw_pending_reg_n_0,
      I3 => \^bvalid_i_reg_0\,
      I4 => \awaddr_hold_reg_n_0_[2]\,
      O => \awaddr_hold[2]_i_1_n_0\
    );
\awaddr_hold[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => s_axi_awvalid,
      I2 => aw_pending_reg_n_0,
      I3 => \^bvalid_i_reg_0\,
      I4 => \awaddr_hold_reg_n_0_[3]\,
      O => \awaddr_hold[3]_i_1_n_0\
    );
\awaddr_hold[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_awaddr(2),
      I1 => s_axi_awvalid,
      I2 => aw_pending_reg_n_0,
      I3 => \^bvalid_i_reg_0\,
      I4 => \awaddr_hold_reg_n_0_[4]\,
      O => \awaddr_hold[4]_i_1_n_0\
    );
\awaddr_hold[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_awaddr(3),
      I1 => s_axi_awvalid,
      I2 => aw_pending_reg_n_0,
      I3 => \^bvalid_i_reg_0\,
      I4 => \awaddr_hold_reg_n_0_[5]\,
      O => \awaddr_hold[5]_i_1_n_0\
    );
\awaddr_hold_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \awaddr_hold[2]_i_1_n_0\,
      Q => \awaddr_hold_reg_n_0_[2]\,
      R => p_0_in
    );
\awaddr_hold_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \awaddr_hold[3]_i_1_n_0\,
      Q => \awaddr_hold_reg_n_0_[3]\,
      R => p_0_in
    );
\awaddr_hold_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \awaddr_hold[4]_i_1_n_0\,
      Q => \awaddr_hold_reg_n_0_[4]\,
      R => p_0_in
    );
\awaddr_hold_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \awaddr_hold[5]_i_1_n_0\,
      Q => \awaddr_hold_reg_n_0_[5]\,
      R => p_0_in
    );
bvalid_i_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => p_0_in
    );
bvalid_i_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55FC55FC55FC5500"
    )
        port map (
      I0 => s_axi_bready,
      I1 => s_axi_awvalid,
      I2 => aw_pending_reg_n_0,
      I3 => \^bvalid_i_reg_0\,
      I4 => s_axi_wvalid,
      I5 => w_pending_reg_n_0,
      O => bvalid_i_i_2_n_0
    );
bvalid_i_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => bvalid_i_i_2_n_0,
      Q => \^bvalid_i_reg_0\,
      R => p_0_in
    );
\control_reg[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => wdata_hold(0),
      I1 => \control_reg[0]_i_2_n_0\,
      I2 => s_axi_wdata(0),
      I3 => control_reg,
      I4 => \^control_reg_reg[0]_0\,
      O => \control_reg[0]_i_1_n_0\
    );
\control_reg[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => w_pending_reg_n_0,
      I1 => \^bvalid_i_reg_0\,
      I2 => s_axi_wvalid,
      O => \control_reg[0]_i_2_n_0\
    );
\control_reg[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000E20000"
    )
        port map (
      I0 => s_axi_wstrb(0),
      I1 => \control_reg[0]_i_2_n_0\,
      I2 => wstrb_hold(0),
      I3 => \awaddr_hold[3]_i_1_n_0\,
      I4 => \period_reg[31]_i_3_n_0\,
      I5 => \awaddr_hold[2]_i_1_n_0\,
      O => control_reg
    );
\control_reg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => wdata_hold(1),
      I1 => \control_reg[0]_i_2_n_0\,
      I2 => s_axi_wdata(1),
      I3 => control_reg,
      I4 => \^control_reg_reg[1]_0\,
      O => \control_reg[1]_i_1_n_0\
    );
\control_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \control_reg[0]_i_1_n_0\,
      Q => \^control_reg_reg[0]_0\,
      R => p_0_in
    );
\control_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \control_reg[1]_i_1_n_0\,
      Q => \^control_reg_reg[1]_0\,
      R => p_0_in
    );
count_reg0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => count_reg0_carry_n_0,
      CO(2) => count_reg0_carry_n_1,
      CO(1) => count_reg0_carry_n_2,
      CO(0) => count_reg0_carry_n_3,
      CYINIT => \^q\(0),
      DI(3 downto 1) => \^q\(3 downto 1),
      DI(0) => \^control_reg_reg[1]_0\,
      O(3) => count_reg0_carry_n_4,
      O(2) => count_reg0_carry_n_5,
      O(1) => count_reg0_carry_n_6,
      O(0) => count_reg0_carry_n_7,
      S(3) => count_reg0_carry_i_1_n_0,
      S(2) => count_reg0_carry_i_2_n_0,
      S(1) => count_reg0_carry_i_3_n_0,
      S(0) => count_reg0_carry_i_4_n_0
    );
\count_reg0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => count_reg0_carry_n_0,
      CO(3 downto 2) => \NLW_count_reg0_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \count_reg0_carry__0_n_2\,
      CO(0) => \count_reg0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \^q\(5 downto 4),
      O(3) => \NLW_count_reg0_carry__0_O_UNCONNECTED\(3),
      O(2) => \count_reg0_carry__0_n_5\,
      O(1) => \count_reg0_carry__0_n_6\,
      O(0) => \count_reg0_carry__0_n_7\,
      S(3) => '0',
      S(2) => \count_reg0_carry_i_1__0_n_0\,
      S(1) => \count_reg0_carry_i_2__0_n_0\,
      S(0) => \count_reg0_carry_i_3__0_n_0\
    );
count_reg0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(4),
      O => count_reg0_carry_i_1_n_0
    );
\count_reg0_carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(7),
      O => \count_reg0_carry_i_1__0_n_0\
    );
count_reg0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      O => count_reg0_carry_i_2_n_0
    );
\count_reg0_carry_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(6),
      O => \count_reg0_carry_i_2__0_n_0\
    );
count_reg0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(2),
      O => count_reg0_carry_i_3_n_0
    );
\count_reg0_carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(5),
      O => \count_reg0_carry_i_3__0_n_0\
    );
count_reg0_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^control_reg_reg[1]_0\,
      O => count_reg0_carry_i_4_n_0
    );
\count_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF01000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => \^q\(0),
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[0]_i_2_n_0\,
      O => \count_reg[0]_i_1_n_0\
    );
\count_reg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(0),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(0),
      O => \count_reg[0]_i_2_n_0\
    );
\count_reg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => count_reg0_carry_n_7,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[1]_i_2_n_0\,
      O => \count_reg[1]_i_1_n_0\
    );
\count_reg[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(1),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(1),
      O => \count_reg[1]_i_2_n_0\
    );
\count_reg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => count_reg0_carry_n_6,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[2]_i_2_n_0\,
      O => \count_reg[2]_i_1_n_0\
    );
\count_reg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(2),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(2),
      O => \count_reg[2]_i_2_n_0\
    );
\count_reg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => count_reg0_carry_n_5,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[3]_i_2_n_0\,
      O => \count_reg[3]_i_1_n_0\
    );
\count_reg[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(3),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(3),
      O => \count_reg[3]_i_2_n_0\
    );
\count_reg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => count_reg0_carry_n_4,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[4]_i_2_n_0\,
      O => \count_reg[4]_i_1_n_0\
    );
\count_reg[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(4),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(4),
      O => \count_reg[4]_i_2_n_0\
    );
\count_reg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => \count_reg0_carry__0_n_7\,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[5]_i_2_n_0\,
      O => \count_reg[5]_i_1_n_0\
    );
\count_reg[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(5),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(5),
      O => \count_reg[5]_i_2_n_0\
    );
\count_reg[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => \count_reg0_carry__0_n_6\,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[6]_i_2_n_0\,
      O => \count_reg[6]_i_1_n_0\
    );
\count_reg[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(6),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(6),
      O => \count_reg[6]_i_2_n_0\
    );
\count_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"444444444444F444"
    )
        port map (
      I0 => \count_reg[7]_i_3_n_0\,
      I1 => \count_reg[7]_i_4_n_0\,
      I2 => \^control_reg_reg[0]_0\,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => period_reg,
      I5 => \count_reg[7]_i_6_n_0\,
      O => \count_reg[7]_i_1_n_0\
    );
\count_reg[7]_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \period_reg_reg_n_0_[3]\,
      I1 => \period_reg_reg_n_0_[2]\,
      I2 => \period_reg_reg_n_0_[1]\,
      I3 => \period_reg_reg_n_0_[0]\,
      I4 => \count_reg[7]_i_14_n_0\,
      O => \count_reg[7]_i_10_n_0\
    );
\count_reg[7]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \period_reg_reg_n_0_[11]\,
      I1 => \period_reg_reg_n_0_[8]\,
      I2 => \period_reg_reg_n_0_[10]\,
      I3 => \period_reg_reg_n_0_[9]\,
      I4 => \count_reg[7]_i_15_n_0\,
      O => \count_reg[7]_i_11_n_0\
    );
\count_reg[7]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \period_reg_reg_n_0_[20]\,
      I1 => \period_reg_reg_n_0_[21]\,
      I2 => \period_reg_reg_n_0_[22]\,
      I3 => \period_reg_reg_n_0_[23]\,
      O => \count_reg[7]_i_12_n_0\
    );
\count_reg[7]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => p_1_in_0(4),
      I1 => p_1_in_0(5),
      I2 => p_1_in_0(6),
      I3 => p_1_in_0(7),
      O => \count_reg[7]_i_13_n_0\
    );
\count_reg[7]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \period_reg_reg_n_0_[4]\,
      I1 => \period_reg_reg_n_0_[5]\,
      I2 => \period_reg_reg_n_0_[6]\,
      I3 => \period_reg_reg_n_0_[7]\,
      O => \count_reg[7]_i_14_n_0\
    );
\count_reg[7]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \period_reg_reg_n_0_[12]\,
      I1 => \period_reg_reg_n_0_[13]\,
      I2 => \period_reg_reg_n_0_[14]\,
      I3 => \period_reg_reg_n_0_[15]\,
      O => \count_reg[7]_i_15_n_0\
    );
\count_reg[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFF10000000"
    )
        port map (
      I0 => period_reg,
      I1 => \count_reg[7]_i_6_n_0\,
      I2 => \count_reg0_carry__0_n_5\,
      I3 => \count_reg[7]_i_5_n_0\,
      I4 => \^control_reg_reg[0]_0\,
      I5 => \count_reg[7]_i_7_n_0\,
      O => \count_reg[7]_i_2_n_0\
    );
\count_reg[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001055555515"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(2),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(2),
      O => \count_reg[7]_i_3_n_0\
    );
\count_reg[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => \period_reg[31]_i_3_n_0\,
      I1 => \awaddr_hold[3]_i_1_n_0\,
      I2 => wstrb_hold(0),
      I3 => \control_reg[0]_i_2_n_0\,
      I4 => s_axi_wstrb(0),
      O => \count_reg[7]_i_4_n_0\
    );
\count_reg[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAA8AA"
    )
        port map (
      I0 => \tick1__10\,
      I1 => \count_reg[7]_i_8_n_0\,
      I2 => \count_reg[7]_i_9_n_0\,
      I3 => \count_reg[7]_i_10_n_0\,
      I4 => \count_reg[7]_i_11_n_0\,
      O => \count_reg[7]_i_5_n_0\
    );
\count_reg[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAAA808"
    )
        port map (
      I0 => \period_reg[31]_i_3_n_0\,
      I1 => s_axi_wstrb(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => wstrb_hold(0),
      I4 => \awaddr_hold[2]_i_1_n_0\,
      I5 => \awaddr_hold[3]_i_1_n_0\,
      O => \count_reg[7]_i_6_n_0\
    );
\count_reg[7]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAA8A00000080"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => s_axi_wdata(7),
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => w_pending_reg_n_0,
      I5 => wdata_hold(7),
      O => \count_reg[7]_i_7_n_0\
    );
\count_reg[7]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \period_reg_reg_n_0_[19]\,
      I1 => \period_reg_reg_n_0_[16]\,
      I2 => \period_reg_reg_n_0_[18]\,
      I3 => \period_reg_reg_n_0_[17]\,
      I4 => \count_reg[7]_i_12_n_0\,
      O => \count_reg[7]_i_8_n_0\
    );
\count_reg[7]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => p_1_in_0(3),
      I1 => p_1_in_0(0),
      I2 => p_1_in_0(2),
      I3 => p_1_in_0(1),
      I4 => \count_reg[7]_i_13_n_0\,
      O => \count_reg[7]_i_9_n_0\
    );
\count_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[0]_i_1_n_0\,
      Q => \^q\(0),
      R => p_0_in
    );
\count_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[1]_i_1_n_0\,
      Q => \^q\(1),
      R => p_0_in
    );
\count_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[2]_i_1_n_0\,
      Q => \^q\(2),
      R => p_0_in
    );
\count_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[3]_i_1_n_0\,
      Q => \^q\(3),
      R => p_0_in
    );
\count_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[4]_i_1_n_0\,
      Q => \^q\(4),
      R => p_0_in
    );
\count_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[5]_i_1_n_0\,
      Q => \^q\(5),
      R => p_0_in
    );
\count_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[6]_i_1_n_0\,
      Q => \^q\(6),
      R => p_0_in
    );
\count_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \count_reg[7]_i_1_n_0\,
      D => \count_reg[7]_i_2_n_0\,
      Q => \^q\(7),
      R => p_0_in
    );
minusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => minusOp_carry_n_0,
      CO(2) => minusOp_carry_n_1,
      CO(1) => minusOp_carry_n_2,
      CO(0) => minusOp_carry_n_3,
      CYINIT => \period_reg_reg_n_0_[0]\,
      DI(3) => \period_reg_reg_n_0_[4]\,
      DI(2) => \period_reg_reg_n_0_[3]\,
      DI(1) => \period_reg_reg_n_0_[2]\,
      DI(0) => \period_reg_reg_n_0_[1]\,
      O(3 downto 0) => minusOp(4 downto 1),
      S(3) => minusOp_carry_i_1_n_0,
      S(2) => minusOp_carry_i_2_n_0,
      S(1) => minusOp_carry_i_3_n_0,
      S(0) => minusOp_carry_i_4_n_0
    );
\minusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => minusOp_carry_n_0,
      CO(3) => \minusOp_carry__0_n_0\,
      CO(2) => \minusOp_carry__0_n_1\,
      CO(1) => \minusOp_carry__0_n_2\,
      CO(0) => \minusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \period_reg_reg_n_0_[8]\,
      DI(2) => \period_reg_reg_n_0_[7]\,
      DI(1) => \period_reg_reg_n_0_[6]\,
      DI(0) => \period_reg_reg_n_0_[5]\,
      O(3 downto 0) => minusOp(8 downto 5),
      S(3) => \minusOp_carry__0_i_1_n_0\,
      S(2) => \minusOp_carry__0_i_2_n_0\,
      S(1) => \minusOp_carry__0_i_3_n_0\,
      S(0) => \minusOp_carry__0_i_4_n_0\
    );
\minusOp_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[8]\,
      O => \minusOp_carry__0_i_1_n_0\
    );
\minusOp_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[7]\,
      O => \minusOp_carry__0_i_2_n_0\
    );
\minusOp_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[6]\,
      O => \minusOp_carry__0_i_3_n_0\
    );
\minusOp_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[5]\,
      O => \minusOp_carry__0_i_4_n_0\
    );
\minusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__0_n_0\,
      CO(3) => \minusOp_carry__1_n_0\,
      CO(2) => \minusOp_carry__1_n_1\,
      CO(1) => \minusOp_carry__1_n_2\,
      CO(0) => \minusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \period_reg_reg_n_0_[12]\,
      DI(2) => \period_reg_reg_n_0_[11]\,
      DI(1) => \period_reg_reg_n_0_[10]\,
      DI(0) => \period_reg_reg_n_0_[9]\,
      O(3 downto 0) => minusOp(12 downto 9),
      S(3) => \minusOp_carry__1_i_1_n_0\,
      S(2) => \minusOp_carry__1_i_2_n_0\,
      S(1) => \minusOp_carry__1_i_3_n_0\,
      S(0) => \minusOp_carry__1_i_4_n_0\
    );
\minusOp_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[12]\,
      O => \minusOp_carry__1_i_1_n_0\
    );
\minusOp_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[11]\,
      O => \minusOp_carry__1_i_2_n_0\
    );
\minusOp_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[10]\,
      O => \minusOp_carry__1_i_3_n_0\
    );
\minusOp_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[9]\,
      O => \minusOp_carry__1_i_4_n_0\
    );
\minusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__1_n_0\,
      CO(3) => \minusOp_carry__2_n_0\,
      CO(2) => \minusOp_carry__2_n_1\,
      CO(1) => \minusOp_carry__2_n_2\,
      CO(0) => \minusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \period_reg_reg_n_0_[16]\,
      DI(2) => \period_reg_reg_n_0_[15]\,
      DI(1) => \period_reg_reg_n_0_[14]\,
      DI(0) => \period_reg_reg_n_0_[13]\,
      O(3 downto 0) => minusOp(16 downto 13),
      S(3) => \minusOp_carry__2_i_1_n_0\,
      S(2) => \minusOp_carry__2_i_2_n_0\,
      S(1) => \minusOp_carry__2_i_3_n_0\,
      S(0) => \minusOp_carry__2_i_4_n_0\
    );
\minusOp_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[16]\,
      O => \minusOp_carry__2_i_1_n_0\
    );
\minusOp_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[15]\,
      O => \minusOp_carry__2_i_2_n_0\
    );
\minusOp_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[14]\,
      O => \minusOp_carry__2_i_3_n_0\
    );
\minusOp_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[13]\,
      O => \minusOp_carry__2_i_4_n_0\
    );
\minusOp_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__2_n_0\,
      CO(3) => \minusOp_carry__3_n_0\,
      CO(2) => \minusOp_carry__3_n_1\,
      CO(1) => \minusOp_carry__3_n_2\,
      CO(0) => \minusOp_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \period_reg_reg_n_0_[20]\,
      DI(2) => \period_reg_reg_n_0_[19]\,
      DI(1) => \period_reg_reg_n_0_[18]\,
      DI(0) => \period_reg_reg_n_0_[17]\,
      O(3 downto 0) => minusOp(20 downto 17),
      S(3) => \minusOp_carry__3_i_1_n_0\,
      S(2) => \minusOp_carry__3_i_2_n_0\,
      S(1) => \minusOp_carry__3_i_3_n_0\,
      S(0) => \minusOp_carry__3_i_4_n_0\
    );
\minusOp_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[20]\,
      O => \minusOp_carry__3_i_1_n_0\
    );
\minusOp_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[19]\,
      O => \minusOp_carry__3_i_2_n_0\
    );
\minusOp_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[18]\,
      O => \minusOp_carry__3_i_3_n_0\
    );
\minusOp_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[17]\,
      O => \minusOp_carry__3_i_4_n_0\
    );
\minusOp_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__3_n_0\,
      CO(3) => \minusOp_carry__4_n_0\,
      CO(2) => \minusOp_carry__4_n_1\,
      CO(1) => \minusOp_carry__4_n_2\,
      CO(0) => \minusOp_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => p_1_in_0(0),
      DI(2) => \period_reg_reg_n_0_[23]\,
      DI(1) => \period_reg_reg_n_0_[22]\,
      DI(0) => \period_reg_reg_n_0_[21]\,
      O(3 downto 0) => minusOp(24 downto 21),
      S(3) => \minusOp_carry__4_i_1_n_0\,
      S(2) => \minusOp_carry__4_i_2_n_0\,
      S(1) => \minusOp_carry__4_i_3_n_0\,
      S(0) => \minusOp_carry__4_i_4_n_0\
    );
\minusOp_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(0),
      O => \minusOp_carry__4_i_1_n_0\
    );
\minusOp_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[23]\,
      O => \minusOp_carry__4_i_2_n_0\
    );
\minusOp_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[22]\,
      O => \minusOp_carry__4_i_3_n_0\
    );
\minusOp_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[21]\,
      O => \minusOp_carry__4_i_4_n_0\
    );
\minusOp_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__4_n_0\,
      CO(3) => \minusOp_carry__5_n_0\,
      CO(2) => \minusOp_carry__5_n_1\,
      CO(1) => \minusOp_carry__5_n_2\,
      CO(0) => \minusOp_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => p_1_in_0(4 downto 1),
      O(3 downto 0) => minusOp(28 downto 25),
      S(3) => \minusOp_carry__5_i_1_n_0\,
      S(2) => \minusOp_carry__5_i_2_n_0\,
      S(1) => \minusOp_carry__5_i_3_n_0\,
      S(0) => \minusOp_carry__5_i_4_n_0\
    );
\minusOp_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(4),
      O => \minusOp_carry__5_i_1_n_0\
    );
\minusOp_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(3),
      O => \minusOp_carry__5_i_2_n_0\
    );
\minusOp_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(2),
      O => \minusOp_carry__5_i_3_n_0\
    );
\minusOp_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(1),
      O => \minusOp_carry__5_i_4_n_0\
    );
\minusOp_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__5_n_0\,
      CO(3 downto 2) => \NLW_minusOp_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \minusOp_carry__6_n_2\,
      CO(0) => \minusOp_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => p_1_in_0(6 downto 5),
      O(3) => \NLW_minusOp_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => minusOp(31 downto 29),
      S(3) => '0',
      S(2) => \minusOp_carry__6_i_1_n_0\,
      S(1) => \minusOp_carry__6_i_2_n_0\,
      S(0) => \minusOp_carry__6_i_3_n_0\
    );
\minusOp_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(7),
      O => \minusOp_carry__6_i_1_n_0\
    );
\minusOp_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(6),
      O => \minusOp_carry__6_i_2_n_0\
    );
\minusOp_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_1_in_0(5),
      O => \minusOp_carry__6_i_3_n_0\
    );
minusOp_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[4]\,
      O => minusOp_carry_i_1_n_0
    );
minusOp_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[3]\,
      O => minusOp_carry_i_2_n_0
    );
minusOp_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[2]\,
      O => minusOp_carry_i_3_n_0
    );
minusOp_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \period_reg_reg_n_0_[1]\,
      O => minusOp_carry_i_4_n_0
    );
\period_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[0]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(0),
      I5 => s_axi_wdata(0),
      O => merge_bytes(0)
    );
\period_reg[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCAFFFAFCCA000A0"
    )
        port map (
      I0 => s_axi_wdata(10),
      I1 => wdata_hold(10),
      I2 => s_axi_wstrb(1),
      I3 => \control_reg[0]_i_2_n_0\,
      I4 => wstrb_hold(1),
      I5 => \period_reg_reg_n_0_[10]\,
      O => merge_bytes(10)
    );
\period_reg[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[11]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(11),
      I5 => s_axi_wdata(11),
      O => merge_bytes(11)
    );
\period_reg[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[12]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(12),
      I5 => s_axi_wdata(12),
      O => merge_bytes(12)
    );
\period_reg[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[13]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(13),
      I5 => s_axi_wdata(13),
      O => merge_bytes(13)
    );
\period_reg[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[14]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(14),
      I5 => s_axi_wdata(14),
      O => merge_bytes(14)
    );
\period_reg[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[15]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(15),
      I5 => s_axi_wdata(15),
      O => merge_bytes(15)
    );
\period_reg[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[16]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(16),
      I5 => s_axi_wdata(16),
      O => merge_bytes(16)
    );
\period_reg[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[17]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(17),
      I5 => s_axi_wdata(17),
      O => merge_bytes(17)
    );
\period_reg[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[18]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(18),
      I5 => s_axi_wdata(18),
      O => merge_bytes(18)
    );
\period_reg[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[19]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(19),
      I5 => s_axi_wdata(19),
      O => merge_bytes(19)
    );
\period_reg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[1]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(1),
      I5 => s_axi_wdata(1),
      O => merge_bytes(1)
    );
\period_reg[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[20]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(20),
      I5 => s_axi_wdata(20),
      O => merge_bytes(20)
    );
\period_reg[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[21]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(21),
      I5 => s_axi_wdata(21),
      O => merge_bytes(21)
    );
\period_reg[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[22]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(22),
      I5 => s_axi_wdata(22),
      O => merge_bytes(22)
    );
\period_reg[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[23]\,
      I1 => wstrb_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(2),
      I4 => wdata_hold(23),
      I5 => s_axi_wdata(23),
      O => merge_bytes(23)
    );
\period_reg[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(0),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(24),
      I5 => s_axi_wdata(24),
      O => merge_bytes(24)
    );
\period_reg[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(25),
      I5 => s_axi_wdata(25),
      O => merge_bytes(25)
    );
\period_reg[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(2),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(26),
      I5 => s_axi_wdata(26),
      O => merge_bytes(26)
    );
\period_reg[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(3),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(27),
      I5 => s_axi_wdata(27),
      O => merge_bytes(27)
    );
\period_reg[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(4),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(28),
      I5 => s_axi_wdata(28),
      O => merge_bytes(28)
    );
\period_reg[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(5),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(29),
      I5 => s_axi_wdata(29),
      O => merge_bytes(29)
    );
\period_reg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[2]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(2),
      I5 => s_axi_wdata(2),
      O => merge_bytes(2)
    );
\period_reg[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(6),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(30),
      I5 => s_axi_wdata(30),
      O => merge_bytes(30)
    );
\period_reg[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222022"
    )
        port map (
      I0 => \period_reg[31]_i_3_n_0\,
      I1 => \period_reg[31]_i_4_n_0\,
      I2 => \period_reg[31]_i_5_n_0\,
      I3 => \period_reg[31]_i_6_n_0\,
      I4 => \period_reg[31]_i_7_n_0\,
      I5 => \period_reg[31]_i_8_n_0\,
      O => period_reg
    );
\period_reg[31]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => aw_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      O => \period_reg[31]_i_10_n_0\
    );
\period_reg[31]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[15]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[15]\,
      I2 => \wdata_hold[14]_i_1_n_0\,
      I3 => \period_reg[31]_i_20_n_0\,
      I4 => \period_reg_reg_n_0_[14]\,
      O => \period_reg[31]_i_11_n_0\
    );
\period_reg[31]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[12]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[12]\,
      I2 => \wdata_hold[13]_i_1_n_0\,
      I3 => \period_reg[31]_i_20_n_0\,
      I4 => \period_reg_reg_n_0_[13]\,
      O => \period_reg[31]_i_12_n_0\
    );
\period_reg[31]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1015D0D51F15DFD5"
    )
        port map (
      I0 => \period_reg_reg_n_0_[10]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(10),
      I5 => s_axi_wdata(10),
      O => \period_reg[31]_i_13_n_0\
    );
\period_reg[31]_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[25]_i_1_n_0\,
      I1 => p_1_in_0(1),
      I2 => \wdata_hold[24]_i_1_n_0\,
      I3 => \period_reg[31]_i_21_n_0\,
      I4 => p_1_in_0(0),
      O => \period_reg[31]_i_14_n_0\
    );
\period_reg[31]_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[26]_i_1_n_0\,
      I1 => p_1_in_0(2),
      I2 => \wdata_hold[27]_i_1_n_0\,
      I3 => \period_reg[31]_i_21_n_0\,
      I4 => p_1_in_0(3),
      O => \period_reg[31]_i_15_n_0\
    );
\period_reg[31]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[0]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[0]\,
      I2 => \wdata_hold[3]_i_1_n_0\,
      I3 => \tick_count[31]_i_4_n_0\,
      I4 => \period_reg_reg_n_0_[3]\,
      O => \period_reg[31]_i_16_n_0\
    );
\period_reg[31]_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[1]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[1]\,
      I2 => p_0_in2_in,
      I3 => \tick_count[31]_i_4_n_0\,
      I4 => \period_reg_reg_n_0_[2]\,
      O => \period_reg[31]_i_17_n_0\
    );
\period_reg[31]_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[7]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[7]\,
      I2 => \wdata_hold[6]_i_1_n_0\,
      I3 => \tick_count[31]_i_4_n_0\,
      I4 => \period_reg_reg_n_0_[6]\,
      O => \period_reg[31]_i_18_n_0\
    );
\period_reg[31]_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => \wdata_hold[4]_i_1_n_0\,
      I1 => \period_reg_reg_n_0_[4]\,
      I2 => \wdata_hold[5]_i_1_n_0\,
      I3 => \tick_count[31]_i_4_n_0\,
      I4 => \period_reg_reg_n_0_[5]\,
      O => \period_reg[31]_i_19_n_0\
    );
\period_reg[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => p_1_in_0(7),
      I1 => wstrb_hold(3),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(3),
      I4 => wdata_hold(31),
      I5 => s_axi_wdata(31),
      O => merge_bytes(31)
    );
\period_reg[31]_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"54555755"
    )
        port map (
      I0 => wstrb_hold(1),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(1),
      O => \period_reg[31]_i_20_n_0\
    );
\period_reg[31]_i_21\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"54555755"
    )
        port map (
      I0 => wstrb_hold(3),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(3),
      O => \period_reg[31]_i_21_n_0\
    );
\period_reg[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00002020000A202A"
    )
        port map (
      I0 => v_counter_override1,
      I1 => s_axi_awaddr(2),
      I2 => \period_reg[31]_i_10_n_0\,
      I3 => \awaddr_hold_reg_n_0_[4]\,
      I4 => s_axi_awaddr(3),
      I5 => \awaddr_hold_reg_n_0_[5]\,
      O => \period_reg[31]_i_3_n_0\
    );
\period_reg[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBABBBBBBBFBBBB"
    )
        port map (
      I0 => \awaddr_hold[2]_i_1_n_0\,
      I1 => \awaddr_hold_reg_n_0_[3]\,
      I2 => \^bvalid_i_reg_0\,
      I3 => aw_pending_reg_n_0,
      I4 => s_axi_awvalid,
      I5 => s_axi_awaddr(1),
      O => \period_reg[31]_i_4_n_0\
    );
\period_reg[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => merge_bytes(30),
      I1 => merge_bytes(31),
      I2 => merge_bytes(28),
      I3 => merge_bytes(29),
      I4 => \period_reg[31]_i_11_n_0\,
      I5 => \period_reg[31]_i_12_n_0\,
      O => \period_reg[31]_i_5_n_0\
    );
\period_reg[31]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => merge_bytes(9),
      I1 => merge_bytes(8),
      I2 => \period_reg[31]_i_13_n_0\,
      I3 => merge_bytes(11),
      I4 => \period_reg[31]_i_14_n_0\,
      I5 => \period_reg[31]_i_15_n_0\,
      O => \period_reg[31]_i_6_n_0\
    );
\period_reg[31]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \period_reg[31]_i_16_n_0\,
      I1 => \period_reg[31]_i_17_n_0\,
      I2 => merge_bytes(19),
      I3 => merge_bytes(18),
      I4 => merge_bytes(16),
      I5 => merge_bytes(17),
      O => \period_reg[31]_i_7_n_0\
    );
\period_reg[31]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => merge_bytes(23),
      I1 => merge_bytes(22),
      I2 => merge_bytes(20),
      I3 => merge_bytes(21),
      I4 => \period_reg[31]_i_18_n_0\,
      I5 => \period_reg[31]_i_19_n_0\,
      O => \period_reg[31]_i_8_n_0\
    );
\period_reg[31]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0E0E0E00"
    )
        port map (
      I0 => w_pending_reg_n_0,
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => aw_pending_reg_n_0,
      I4 => s_axi_awvalid,
      O => v_counter_override1
    );
\period_reg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[3]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(3),
      I5 => s_axi_wdata(3),
      O => merge_bytes(3)
    );
\period_reg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[4]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(4),
      I5 => s_axi_wdata(4),
      O => merge_bytes(4)
    );
\period_reg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[5]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(5),
      I5 => s_axi_wdata(5),
      O => merge_bytes(5)
    );
\period_reg[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[6]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(6),
      I5 => s_axi_wdata(6),
      O => merge_bytes(6)
    );
\period_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[7]\,
      I1 => wstrb_hold(0),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(0),
      I4 => wdata_hold(7),
      I5 => s_axi_wdata(7),
      O => merge_bytes(7)
    );
\period_reg[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[8]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(8),
      I5 => s_axi_wdata(8),
      O => merge_bytes(8)
    );
\period_reg[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFEA2F2AE0EA202A"
    )
        port map (
      I0 => \period_reg_reg_n_0_[9]\,
      I1 => wstrb_hold(1),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wstrb(1),
      I4 => wdata_hold(9),
      I5 => s_axi_wdata(9),
      O => merge_bytes(9)
    );
\period_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(0),
      Q => \period_reg_reg_n_0_[0]\,
      R => p_0_in
    );
\period_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(10),
      Q => \period_reg_reg_n_0_[10]\,
      R => p_0_in
    );
\period_reg_reg[11]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(11),
      Q => \period_reg_reg_n_0_[11]\,
      S => p_0_in
    );
\period_reg_reg[12]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(12),
      Q => \period_reg_reg_n_0_[12]\,
      S => p_0_in
    );
\period_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(13),
      Q => \period_reg_reg_n_0_[13]\,
      R => p_0_in
    );
\period_reg_reg[14]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(14),
      Q => \period_reg_reg_n_0_[14]\,
      S => p_0_in
    );
\period_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(15),
      Q => \period_reg_reg_n_0_[15]\,
      R => p_0_in
    );
\period_reg_reg[16]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(16),
      Q => \period_reg_reg_n_0_[16]\,
      S => p_0_in
    );
\period_reg_reg[17]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(17),
      Q => \period_reg_reg_n_0_[17]\,
      S => p_0_in
    );
\period_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(18),
      Q => \period_reg_reg_n_0_[18]\,
      R => p_0_in
    );
\period_reg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(19),
      Q => \period_reg_reg_n_0_[19]\,
      R => p_0_in
    );
\period_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(1),
      Q => \period_reg_reg_n_0_[1]\,
      R => p_0_in
    );
\period_reg_reg[20]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(20),
      Q => \period_reg_reg_n_0_[20]\,
      S => p_0_in
    );
\period_reg_reg[21]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(21),
      Q => \period_reg_reg_n_0_[21]\,
      S => p_0_in
    );
\period_reg_reg[22]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(22),
      Q => \period_reg_reg_n_0_[22]\,
      S => p_0_in
    );
\period_reg_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(23),
      Q => \period_reg_reg_n_0_[23]\,
      R => p_0_in
    );
\period_reg_reg[24]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(24),
      Q => p_1_in_0(0),
      S => p_0_in
    );
\period_reg_reg[25]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(25),
      Q => p_1_in_0(1),
      S => p_0_in
    );
\period_reg_reg[26]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(26),
      Q => p_1_in_0(2),
      S => p_0_in
    );
\period_reg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(27),
      Q => p_1_in_0(3),
      R => p_0_in
    );
\period_reg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(28),
      Q => p_1_in_0(4),
      R => p_0_in
    );
\period_reg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(29),
      Q => p_1_in_0(5),
      R => p_0_in
    );
\period_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(2),
      Q => \period_reg_reg_n_0_[2]\,
      R => p_0_in
    );
\period_reg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(30),
      Q => p_1_in_0(6),
      R => p_0_in
    );
\period_reg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(31),
      Q => p_1_in_0(7),
      R => p_0_in
    );
\period_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(3),
      Q => \period_reg_reg_n_0_[3]\,
      R => p_0_in
    );
\period_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(4),
      Q => \period_reg_reg_n_0_[4]\,
      R => p_0_in
    );
\period_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(5),
      Q => \period_reg_reg_n_0_[5]\,
      R => p_0_in
    );
\period_reg_reg[6]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(6),
      Q => \period_reg_reg_n_0_[6]\,
      S => p_0_in
    );
\period_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(7),
      Q => \period_reg_reg_n_0_[7]\,
      R => p_0_in
    );
\period_reg_reg[8]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(8),
      Q => \period_reg_reg_n_0_[8]\,
      S => p_0_in
    );
\period_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => period_reg,
      D => merge_bytes(9),
      Q => \period_reg_reg_n_0_[9]\,
      R => p_0_in
    );
plusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => plusOp_carry_n_0,
      CO(2) => plusOp_carry_n_1,
      CO(1) => plusOp_carry_n_2,
      CO(0) => plusOp_carry_n_3,
      CYINIT => tick_count(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(4 downto 1),
      S(3 downto 0) => tick_count(4 downto 1)
    );
\plusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => plusOp_carry_n_0,
      CO(3) => \plusOp_carry__0_n_0\,
      CO(2) => \plusOp_carry__0_n_1\,
      CO(1) => \plusOp_carry__0_n_2\,
      CO(0) => \plusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(8 downto 5),
      S(3 downto 0) => tick_count(8 downto 5)
    );
\plusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__0_n_0\,
      CO(3) => \plusOp_carry__1_n_0\,
      CO(2) => \plusOp_carry__1_n_1\,
      CO(1) => \plusOp_carry__1_n_2\,
      CO(0) => \plusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(12 downto 9),
      S(3 downto 0) => tick_count(12 downto 9)
    );
\plusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__1_n_0\,
      CO(3) => \plusOp_carry__2_n_0\,
      CO(2) => \plusOp_carry__2_n_1\,
      CO(1) => \plusOp_carry__2_n_2\,
      CO(0) => \plusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(16 downto 13),
      S(3 downto 0) => tick_count(16 downto 13)
    );
\plusOp_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__2_n_0\,
      CO(3) => \plusOp_carry__3_n_0\,
      CO(2) => \plusOp_carry__3_n_1\,
      CO(1) => \plusOp_carry__3_n_2\,
      CO(0) => \plusOp_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(20 downto 17),
      S(3 downto 0) => tick_count(20 downto 17)
    );
\plusOp_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__3_n_0\,
      CO(3) => \plusOp_carry__4_n_0\,
      CO(2) => \plusOp_carry__4_n_1\,
      CO(1) => \plusOp_carry__4_n_2\,
      CO(0) => \plusOp_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(24 downto 21),
      S(3 downto 0) => tick_count(24 downto 21)
    );
\plusOp_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__4_n_0\,
      CO(3) => \plusOp_carry__5_n_0\,
      CO(2) => \plusOp_carry__5_n_1\,
      CO(1) => \plusOp_carry__5_n_2\,
      CO(0) => \plusOp_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(28 downto 25),
      S(3 downto 0) => tick_count(28 downto 25)
    );
\plusOp_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__5_n_0\,
      CO(3 downto 2) => \NLW_plusOp_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \plusOp_carry__6_n_2\,
      CO(0) => \plusOp_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_plusOp_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => plusOp(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => tick_count(31 downto 29)
    );
\rdata_i[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \rdata_i[0]_i_2_n_0\,
      I1 => s_axi_araddr(3),
      O => p_1_in(0)
    );
\rdata_i[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000F0CC00FFAAF0"
    )
        port map (
      I0 => \period_reg_reg_n_0_[0]\,
      I1 => \^q\(0),
      I2 => \^control_reg_reg[0]_0\,
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      I5 => s_axi_araddr(0),
      O => \rdata_i[0]_i_2_n_0\
    );
\rdata_i[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[10]\,
      O => p_1_in(10)
    );
\rdata_i[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[11]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(11)
    );
\rdata_i[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[12]\,
      O => p_1_in(12)
    );
\rdata_i[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[13]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(13)
    );
\rdata_i[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[14]\,
      O => p_1_in(14)
    );
\rdata_i[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[15]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(15)
    );
\rdata_i[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[16]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(16)
    );
\rdata_i[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[17]\,
      O => p_1_in(17)
    );
\rdata_i[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[18]\,
      O => p_1_in(18)
    );
\rdata_i[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[19]\,
      O => p_1_in(19)
    );
\rdata_i[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000BBE288E2"
    )
        port map (
      I0 => \^control_reg_reg[1]_0\,
      I1 => s_axi_araddr(0),
      I2 => \^q\(1),
      I3 => s_axi_araddr(1),
      I4 => \period_reg_reg_n_0_[1]\,
      I5 => \rdata_i[2]_i_2_n_0\,
      O => p_1_in(1)
    );
\rdata_i[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[20]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(20)
    );
\rdata_i[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[21]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(21)
    );
\rdata_i[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => \period_reg_reg_n_0_[22]\,
      O => p_1_in(22)
    );
\rdata_i[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[23]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(23)
    );
\rdata_i[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => p_1_in_0(0),
      O => p_1_in(24)
    );
\rdata_i[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => p_1_in_0(1),
      O => p_1_in(25)
    );
\rdata_i[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => p_1_in_0(2),
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(26)
    );
\rdata_i[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => p_1_in_0(3),
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(27)
    );
\rdata_i[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => p_1_in_0(4),
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(28)
    );
\rdata_i[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => p_1_in_0(5),
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(29)
    );
\rdata_i[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0F0C000A000C00"
    )
        port map (
      I0 => \^debug_tick\,
      I1 => \period_reg_reg_n_0_[2]\,
      I2 => \rdata_i[2]_i_2_n_0\,
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(2),
      O => p_1_in(2)
    );
\rdata_i[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(3),
      O => \rdata_i[2]_i_2_n_0\
    );
\rdata_i[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00060002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(0),
      I4 => p_1_in_0(6),
      O => p_1_in(30)
    );
\rdata_i[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^rvalid_i_reg_0\,
      O => \rdata_i[31]_i_1_n_0\
    );
\rdata_i[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => p_1_in_0(7),
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(31)
    );
\rdata_i[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003020000000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[3]\,
      I1 => s_axi_araddr(3),
      I2 => s_axi_araddr(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(3),
      O => p_1_in(3)
    );
\rdata_i[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003020000000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[4]\,
      I1 => s_axi_araddr(3),
      I2 => s_axi_araddr(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(4),
      O => p_1_in(4)
    );
\rdata_i[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003020000000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[5]\,
      I1 => s_axi_araddr(3),
      I2 => s_axi_araddr(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(5),
      O => p_1_in(5)
    );
\rdata_i[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003020000000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[6]\,
      I1 => s_axi_araddr(3),
      I2 => s_axi_araddr(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(6),
      O => p_1_in(6)
    );
\rdata_i[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003020000000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[7]\,
      I1 => s_axi_araddr(3),
      I2 => s_axi_araddr(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(7),
      O => p_1_in(7)
    );
\rdata_i[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[8]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(8)
    );
\rdata_i[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000200"
    )
        port map (
      I0 => \period_reg_reg_n_0_[9]\,
      I1 => s_axi_araddr(0),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(2),
      O => p_1_in(9)
    );
\rdata_i_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(0),
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\rdata_i_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(10),
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\rdata_i_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(11),
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\rdata_i_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(12),
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\rdata_i_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(13),
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\rdata_i_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(14),
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\rdata_i_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(15),
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\rdata_i_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(16),
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\rdata_i_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(17),
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\rdata_i_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(18),
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\rdata_i_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(19),
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\rdata_i_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(1),
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\rdata_i_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(20),
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\rdata_i_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(21),
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\rdata_i_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(22),
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\rdata_i_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(23),
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\rdata_i_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(24),
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\rdata_i_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(25),
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\rdata_i_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(26),
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\rdata_i_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(27),
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\rdata_i_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(28),
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\rdata_i_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(29),
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\rdata_i_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(2),
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\rdata_i_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(30),
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\rdata_i_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(31),
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\rdata_i_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(3),
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\rdata_i_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(4),
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\rdata_i_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(5),
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\rdata_i_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(6),
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\rdata_i_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(7),
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\rdata_i_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(8),
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\rdata_i_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rdata_i[31]_i_1_n_0\,
      D => p_1_in(9),
      Q => s_axi_rdata(9),
      R => p_0_in
    );
rvalid_i_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => s_axi_rready,
      I2 => \^rvalid_i_reg_0\,
      O => rvalid_i_i_1_n_0
    );
rvalid_i_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => rvalid_i_i_1_n_0,
      Q => \^rvalid_i_reg_0\,
      R => p_0_in
    );
s_axi_arready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^rvalid_i_reg_0\,
      O => s_axi_arready
    );
s_axi_awready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^bvalid_i_reg_0\,
      I1 => aw_pending_reg_n_0,
      O => s_axi_awready
    );
s_axi_wready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => w_pending_reg_n_0,
      I1 => \^bvalid_i_reg_0\,
      O => s_axi_wready
    );
tick1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tick1_carry_n_0,
      CO(2) => tick1_carry_n_1,
      CO(1) => tick1_carry_n_2,
      CO(0) => tick1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_tick1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => tick1_carry_i_1_n_0,
      S(2) => tick1_carry_i_2_n_0,
      S(1) => tick1_carry_i_3_n_0,
      S(0) => tick1_carry_i_4_n_0
    );
\tick1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tick1_carry_n_0,
      CO(3) => \tick1_carry__0_n_0\,
      CO(2) => \tick1_carry__0_n_1\,
      CO(1) => \tick1_carry__0_n_2\,
      CO(0) => \tick1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_tick1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \tick1_carry__0_i_1_n_0\,
      S(2) => \tick1_carry__0_i_2_n_0\,
      S(1) => \tick1_carry__0_i_3_n_0\,
      S(0) => \tick1_carry__0_i_4_n_0\
    );
\tick1_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(23),
      I1 => minusOp(23),
      I2 => tick_count(21),
      I3 => minusOp(21),
      I4 => minusOp(22),
      I5 => tick_count(22),
      O => \tick1_carry__0_i_1_n_0\
    );
\tick1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(20),
      I1 => minusOp(20),
      I2 => tick_count(18),
      I3 => minusOp(18),
      I4 => minusOp(19),
      I5 => tick_count(19),
      O => \tick1_carry__0_i_2_n_0\
    );
\tick1_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(17),
      I1 => minusOp(17),
      I2 => tick_count(15),
      I3 => minusOp(15),
      I4 => minusOp(16),
      I5 => tick_count(16),
      O => \tick1_carry__0_i_3_n_0\
    );
\tick1_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(12),
      I1 => minusOp(12),
      I2 => tick_count(13),
      I3 => minusOp(13),
      I4 => minusOp(14),
      I5 => tick_count(14),
      O => \tick1_carry__0_i_4_n_0\
    );
\tick1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick1_carry__0_n_0\,
      CO(3) => \NLW_tick1_carry__1_CO_UNCONNECTED\(3),
      CO(2) => \tick1__10\,
      CO(1) => \tick1_carry__1_n_2\,
      CO(0) => \tick1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_tick1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \tick1_carry__1_i_1_n_0\,
      S(1) => \tick1_carry__1_i_2_n_0\,
      S(0) => \tick1_carry__1_i_3_n_0\
    );
\tick1_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(31),
      I1 => tick_count(31),
      I2 => minusOp(30),
      I3 => tick_count(30),
      O => \tick1_carry__1_i_1_n_0\
    );
\tick1_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(27),
      I1 => minusOp(27),
      I2 => tick_count(28),
      I3 => minusOp(28),
      I4 => minusOp(29),
      I5 => tick_count(29),
      O => \tick1_carry__1_i_2_n_0\
    );
\tick1_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(24),
      I1 => minusOp(24),
      I2 => tick_count(25),
      I3 => minusOp(25),
      I4 => minusOp(26),
      I5 => tick_count(26),
      O => \tick1_carry__1_i_3_n_0\
    );
tick1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(9),
      I1 => minusOp(9),
      I2 => tick_count(10),
      I3 => minusOp(10),
      I4 => minusOp(11),
      I5 => tick_count(11),
      O => tick1_carry_i_1_n_0
    );
tick1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(6),
      I1 => minusOp(6),
      I2 => tick_count(7),
      I3 => minusOp(7),
      I4 => minusOp(8),
      I5 => tick_count(8),
      O => tick1_carry_i_2_n_0
    );
tick1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tick_count(3),
      I1 => minusOp(3),
      I2 => tick_count(4),
      I3 => minusOp(4),
      I4 => minusOp(5),
      I5 => tick_count(5),
      O => tick1_carry_i_3_n_0
    );
tick1_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6006000000006006"
    )
        port map (
      I0 => \period_reg_reg_n_0_[0]\,
      I1 => tick_count(0),
      I2 => tick_count(2),
      I3 => minusOp(2),
      I4 => tick_count(1),
      I5 => minusOp(1),
      O => tick1_carry_i_4_n_0
    );
\tick_count[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055551151"
    )
        port map (
      I0 => tick_count(0),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(0)
    );
\tick_count[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(10),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(10)
    );
\tick_count[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(11),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(11)
    );
\tick_count[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(12),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(12)
    );
\tick_count[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(13),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(13)
    );
\tick_count[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(14),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(14)
    );
\tick_count[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(15),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(15)
    );
\tick_count[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(16),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(16)
    );
\tick_count[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(17),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(17)
    );
\tick_count[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(18),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(18)
    );
\tick_count[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(19),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(19)
    );
\tick_count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(1),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(1)
    );
\tick_count[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(20),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(20)
    );
\tick_count[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(21),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(21)
    );
\tick_count[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(22),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(22)
    );
\tick_count[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(23),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(23)
    );
\tick_count[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(24),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(24)
    );
\tick_count[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(25),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(25)
    );
\tick_count[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(26),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(26)
    );
\tick_count[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(27),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(27)
    );
\tick_count[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(28),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(28)
    );
\tick_count[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(29),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(29)
    );
\tick_count[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(2),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(2)
    );
\tick_count[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(30),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(30)
    );
\tick_count[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000DFFFF"
    )
        port map (
      I0 => \^control_reg_reg[0]_0\,
      I1 => \count_reg[7]_i_5_n_0\,
      I2 => period_reg,
      I3 => \count_reg[7]_i_6_n_0\,
      I4 => s_axi_aresetn,
      O => \tick_count[31]_i_1_n_0\
    );
\tick_count[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFDFD5"
    )
        port map (
      I0 => \count_reg[7]_i_6_n_0\,
      I1 => wdata_hold(2),
      I2 => \control_reg[0]_i_2_n_0\,
      I3 => s_axi_wdata(2),
      I4 => \awaddr_hold[2]_i_1_n_0\,
      O => \tick_count[31]_i_2_n_0\
    );
\tick_count[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(31),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(31)
    );
\tick_count[31]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"54555755"
    )
        port map (
      I0 => wstrb_hold(0),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      O => \tick_count[31]_i_4_n_0\
    );
\tick_count[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(3),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(3)
    );
\tick_count[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(4),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(4)
    );
\tick_count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(5),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(5)
    );
\tick_count[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(6),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(6)
    );
\tick_count[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(7),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(7)
    );
\tick_count[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(8),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(8)
    );
\tick_count[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAA22A2"
    )
        port map (
      I0 => plusOp(9),
      I1 => \period_reg[31]_i_3_n_0\,
      I2 => \tick_count[31]_i_4_n_0\,
      I3 => \awaddr_hold[2]_i_1_n_0\,
      I4 => \awaddr_hold[3]_i_1_n_0\,
      I5 => period_reg,
      O => p_2_in(9)
    );
\tick_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(0),
      Q => tick_count(0),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(10),
      Q => tick_count(10),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(11),
      Q => tick_count(11),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(12),
      Q => tick_count(12),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(13),
      Q => tick_count(13),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(14),
      Q => tick_count(14),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(15),
      Q => tick_count(15),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(16),
      Q => tick_count(16),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(17),
      Q => tick_count(17),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(18),
      Q => tick_count(18),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(19),
      Q => tick_count(19),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(1),
      Q => tick_count(1),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(20),
      Q => tick_count(20),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(21),
      Q => tick_count(21),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(22),
      Q => tick_count(22),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(23),
      Q => tick_count(23),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(24),
      Q => tick_count(24),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(25),
      Q => tick_count(25),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(26),
      Q => tick_count(26),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(27),
      Q => tick_count(27),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(28),
      Q => tick_count(28),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(29),
      Q => tick_count(29),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(2),
      Q => tick_count(2),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(30),
      Q => tick_count(30),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(31),
      Q => tick_count(31),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(3),
      Q => tick_count(3),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(4),
      Q => tick_count(4),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(5),
      Q => tick_count(5),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(6),
      Q => tick_count(6),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(7),
      Q => tick_count(7),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(8),
      Q => tick_count(8),
      R => \tick_count[31]_i_1_n_0\
    );
\tick_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \tick_count[31]_i_2_n_0\,
      D => p_2_in(9),
      Q => tick_count(9),
      R => \tick_count[31]_i_1_n_0\
    );
tick_pulse_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^control_reg_reg[0]_0\,
      I1 => \count_reg[7]_i_5_n_0\,
      I2 => period_reg,
      I3 => \count_reg[7]_i_6_n_0\,
      I4 => s_axi_aresetn,
      O => tick_pulse_i_1_n_0
    );
tick_pulse_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => tick_pulse_i_1_n_0,
      Q => \^debug_tick\,
      R => '0'
    );
w_pending_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88008800880088A8"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => w_pending_reg_n_0,
      I2 => s_axi_wvalid,
      I3 => \^bvalid_i_reg_0\,
      I4 => aw_pending_reg_n_0,
      I5 => s_axi_awvalid,
      O => w_pending_i_1_n_0
    );
w_pending_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => w_pending_i_1_n_0,
      Q => w_pending_reg_n_0,
      R => '0'
    );
\wdata_hold[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(0),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(0),
      O => \wdata_hold[0]_i_1_n_0\
    );
\wdata_hold[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wdata(10),
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => w_pending_reg_n_0,
      I4 => wdata_hold(10),
      O => \wdata_hold[10]_i_1_n_0\
    );
\wdata_hold[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(11),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(11),
      O => \wdata_hold[11]_i_1_n_0\
    );
\wdata_hold[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(12),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(12),
      O => \wdata_hold[12]_i_1_n_0\
    );
\wdata_hold[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(13),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(13),
      O => \wdata_hold[13]_i_1_n_0\
    );
\wdata_hold[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(14),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(14),
      O => \wdata_hold[14]_i_1_n_0\
    );
\wdata_hold[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(15),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(15),
      O => \wdata_hold[15]_i_1_n_0\
    );
\wdata_hold[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(16),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(16),
      O => \wdata_hold[16]_i_1_n_0\
    );
\wdata_hold[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(17),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(17),
      O => \wdata_hold[17]_i_1_n_0\
    );
\wdata_hold[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(18),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(18),
      O => \wdata_hold[18]_i_1_n_0\
    );
\wdata_hold[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(19),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(19),
      O => \wdata_hold[19]_i_1_n_0\
    );
\wdata_hold[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(1),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(1),
      O => \wdata_hold[1]_i_1_n_0\
    );
\wdata_hold[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(20),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(20),
      O => \wdata_hold[20]_i_1_n_0\
    );
\wdata_hold[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(21),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(21),
      O => \wdata_hold[21]_i_1_n_0\
    );
\wdata_hold[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(22),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(22),
      O => \wdata_hold[22]_i_1_n_0\
    );
\wdata_hold[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(23),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(23),
      O => \wdata_hold[23]_i_1_n_0\
    );
\wdata_hold[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(24),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(24),
      O => \wdata_hold[24]_i_1_n_0\
    );
\wdata_hold[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(25),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(25),
      O => \wdata_hold[25]_i_1_n_0\
    );
\wdata_hold[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(26),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(26),
      O => \wdata_hold[26]_i_1_n_0\
    );
\wdata_hold[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(27),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(27),
      O => \wdata_hold[27]_i_1_n_0\
    );
\wdata_hold[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(28),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(28),
      O => \wdata_hold[28]_i_1_n_0\
    );
\wdata_hold[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(29),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(29),
      O => \wdata_hold[29]_i_1_n_0\
    );
\wdata_hold[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(2),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(2),
      O => p_0_in2_in
    );
\wdata_hold[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(30),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(30),
      O => \wdata_hold[30]_i_1_n_0\
    );
\wdata_hold[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(31),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(31),
      O => \wdata_hold[31]_i_1_n_0\
    );
\wdata_hold[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(3),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(3),
      O => \wdata_hold[3]_i_1_n_0\
    );
\wdata_hold[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(4),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(4),
      O => \wdata_hold[4]_i_1_n_0\
    );
\wdata_hold[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(5),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(5),
      O => \wdata_hold[5]_i_1_n_0\
    );
\wdata_hold[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(6),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(6),
      O => \wdata_hold[6]_i_1_n_0\
    );
\wdata_hold[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(7),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(7),
      O => \wdata_hold[7]_i_1_n_0\
    );
\wdata_hold[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(8),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(8),
      O => \wdata_hold[8]_i_1_n_0\
    );
\wdata_hold[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ABAAA8AA"
    )
        port map (
      I0 => wdata_hold(9),
      I1 => w_pending_reg_n_0,
      I2 => \^bvalid_i_reg_0\,
      I3 => s_axi_wvalid,
      I4 => s_axi_wdata(9),
      O => \wdata_hold[9]_i_1_n_0\
    );
\wdata_hold_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[0]_i_1_n_0\,
      Q => wdata_hold(0),
      R => p_0_in
    );
\wdata_hold_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[10]_i_1_n_0\,
      Q => wdata_hold(10),
      R => p_0_in
    );
\wdata_hold_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[11]_i_1_n_0\,
      Q => wdata_hold(11),
      R => p_0_in
    );
\wdata_hold_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[12]_i_1_n_0\,
      Q => wdata_hold(12),
      R => p_0_in
    );
\wdata_hold_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[13]_i_1_n_0\,
      Q => wdata_hold(13),
      R => p_0_in
    );
\wdata_hold_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[14]_i_1_n_0\,
      Q => wdata_hold(14),
      R => p_0_in
    );
\wdata_hold_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[15]_i_1_n_0\,
      Q => wdata_hold(15),
      R => p_0_in
    );
\wdata_hold_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[16]_i_1_n_0\,
      Q => wdata_hold(16),
      R => p_0_in
    );
\wdata_hold_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[17]_i_1_n_0\,
      Q => wdata_hold(17),
      R => p_0_in
    );
\wdata_hold_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[18]_i_1_n_0\,
      Q => wdata_hold(18),
      R => p_0_in
    );
\wdata_hold_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[19]_i_1_n_0\,
      Q => wdata_hold(19),
      R => p_0_in
    );
\wdata_hold_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[1]_i_1_n_0\,
      Q => wdata_hold(1),
      R => p_0_in
    );
\wdata_hold_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[20]_i_1_n_0\,
      Q => wdata_hold(20),
      R => p_0_in
    );
\wdata_hold_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[21]_i_1_n_0\,
      Q => wdata_hold(21),
      R => p_0_in
    );
\wdata_hold_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[22]_i_1_n_0\,
      Q => wdata_hold(22),
      R => p_0_in
    );
\wdata_hold_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[23]_i_1_n_0\,
      Q => wdata_hold(23),
      R => p_0_in
    );
\wdata_hold_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[24]_i_1_n_0\,
      Q => wdata_hold(24),
      R => p_0_in
    );
\wdata_hold_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[25]_i_1_n_0\,
      Q => wdata_hold(25),
      R => p_0_in
    );
\wdata_hold_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[26]_i_1_n_0\,
      Q => wdata_hold(26),
      R => p_0_in
    );
\wdata_hold_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[27]_i_1_n_0\,
      Q => wdata_hold(27),
      R => p_0_in
    );
\wdata_hold_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[28]_i_1_n_0\,
      Q => wdata_hold(28),
      R => p_0_in
    );
\wdata_hold_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[29]_i_1_n_0\,
      Q => wdata_hold(29),
      R => p_0_in
    );
\wdata_hold_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => p_0_in2_in,
      Q => wdata_hold(2),
      R => p_0_in
    );
\wdata_hold_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[30]_i_1_n_0\,
      Q => wdata_hold(30),
      R => p_0_in
    );
\wdata_hold_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[31]_i_1_n_0\,
      Q => wdata_hold(31),
      R => p_0_in
    );
\wdata_hold_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[3]_i_1_n_0\,
      Q => wdata_hold(3),
      R => p_0_in
    );
\wdata_hold_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[4]_i_1_n_0\,
      Q => wdata_hold(4),
      R => p_0_in
    );
\wdata_hold_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[5]_i_1_n_0\,
      Q => wdata_hold(5),
      R => p_0_in
    );
\wdata_hold_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[6]_i_1_n_0\,
      Q => wdata_hold(6),
      R => p_0_in
    );
\wdata_hold_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[7]_i_1_n_0\,
      Q => wdata_hold(7),
      R => p_0_in
    );
\wdata_hold_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[8]_i_1_n_0\,
      Q => wdata_hold(8),
      R => p_0_in
    );
\wdata_hold_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wdata_hold[9]_i_1_n_0\,
      Q => wdata_hold(9),
      R => p_0_in
    );
\wstrb_hold[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wstrb(0),
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => w_pending_reg_n_0,
      I4 => wstrb_hold(0),
      O => \wstrb_hold[0]_i_1_n_0\
    );
\wstrb_hold[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wstrb(1),
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => w_pending_reg_n_0,
      I4 => wstrb_hold(1),
      O => \wstrb_hold[1]_i_1_n_0\
    );
\wstrb_hold[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wstrb(2),
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => w_pending_reg_n_0,
      I4 => wstrb_hold(2),
      O => \wstrb_hold[2]_i_1_n_0\
    );
\wstrb_hold[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wstrb(3),
      I1 => s_axi_wvalid,
      I2 => \^bvalid_i_reg_0\,
      I3 => w_pending_reg_n_0,
      I4 => wstrb_hold(3),
      O => \wstrb_hold[3]_i_1_n_0\
    );
\wstrb_hold_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wstrb_hold[0]_i_1_n_0\,
      Q => wstrb_hold(0),
      R => p_0_in
    );
\wstrb_hold_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wstrb_hold[1]_i_1_n_0\,
      Q => wstrb_hold(1),
      R => p_0_in
    );
\wstrb_hold_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wstrb_hold[2]_i_1_n_0\,
      Q => wstrb_hold(2),
      R => p_0_in
    );
\wstrb_hold_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \wstrb_hold[3]_i_1_n_0\,
      Q => wstrb_hold(3),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bd_counter_axi_lite_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    debug_count : out STD_LOGIC_VECTOR ( 7 downto 0 );
    debug_enable : out STD_LOGIC;
    debug_up : out STD_LOGIC;
    debug_tick : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_bd_counter_axi_lite_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_bd_counter_axi_lite_0_0 : entity is "system_bd_counter_axi_lite_0_0,counter_axi_lite,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of system_bd_counter_axi_lite_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of system_bd_counter_axi_lite_0_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of system_bd_counter_axi_lite_0_0 : entity is "counter_axi_lite,Vivado 2018.3";
end system_bd_counter_axi_lite_0_0;

architecture STRUCTURE of system_bd_counter_axi_lite_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s_axi_aclk : signal is "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_bd_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
  attribute x_interface_parameter of s_axi_aresetn : signal is "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute x_interface_info of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute x_interface_info of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute x_interface_info of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute x_interface_info of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute x_interface_info of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute x_interface_info of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute x_interface_info of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute x_interface_info of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute x_interface_info of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute x_interface_info of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute x_interface_info of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute x_interface_parameter of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN system_bd_processing_system7_0_1_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute x_interface_info of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute x_interface_info of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute x_interface_info of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute x_interface_info of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
begin
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.system_bd_counter_axi_lite_0_0_counter_axi_lite
     port map (
      Q(7 downto 0) => debug_count(7 downto 0),
      bvalid_i_reg_0 => s_axi_bvalid,
      \control_reg_reg[0]_0\ => debug_enable,
      \control_reg_reg[1]_0\ => debug_up,
      debug_tick => debug_tick,
      rvalid_i_reg_0 => s_axi_rvalid,
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(3 downto 0) => s_axi_araddr(5 downto 2),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(3 downto 0) => s_axi_awaddr(5 downto 2),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid
    );
end STRUCTURE;
