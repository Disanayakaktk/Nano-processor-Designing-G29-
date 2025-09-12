// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Sun May 18 11:27:03 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_RegBank_0_0/design_1_RegBank_0_0_stub.v
// Design      : design_1_RegBank_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "RegBank,Vivado 2018.1" *)
module design_1_RegBank_0_0(RegSel, Clk, En, Reset, Data_IN, Data_Bus_0, 
  Data_Bus_1, Data_Bus_2, Data_Bus_3, Data_Bus_4, Data_Bus_5, Data_Bus_6, Data_Bus_7)
/* synthesis syn_black_box black_box_pad_pin="RegSel[2:0],Clk,En,Reset,Data_IN[3:0],Data_Bus_0[3:0],Data_Bus_1[3:0],Data_Bus_2[3:0],Data_Bus_3[3:0],Data_Bus_4[3:0],Data_Bus_5[3:0],Data_Bus_6[3:0],Data_Bus_7[3:0]" */;
  input [2:0]RegSel;
  input Clk;
  input En;
  input Reset;
  input [3:0]Data_IN;
  output [3:0]Data_Bus_0;
  output [3:0]Data_Bus_1;
  output [3:0]Data_Bus_2;
  output [3:0]Data_Bus_3;
  output [3:0]Data_Bus_4;
  output [3:0]Data_Bus_5;
  output [3:0]Data_Bus_6;
  output [3:0]Data_Bus_7;
endmodule
