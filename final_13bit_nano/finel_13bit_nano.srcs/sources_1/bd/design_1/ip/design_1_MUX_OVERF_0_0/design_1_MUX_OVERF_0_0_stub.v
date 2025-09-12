// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon May 26 14:12:13 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_MUX_OVERF_0_0/design_1_MUX_OVERF_0_0_stub.v
// Design      : design_1_MUX_OVERF_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "MUX_OVERF,Vivado 2018.1" *)
module design_1_MUX_OVERF_0_0(REG_READ, LORD, ALU_OVERF, MUL_OVERF, ALU_ZERO, 
  MUL_ZERO, OVERFLOW, ZEROO)
/* synthesis syn_black_box black_box_pad_pin="REG_READ,LORD[1:0],ALU_OVERF,MUL_OVERF,ALU_ZERO,MUL_ZERO,OVERFLOW,ZEROO" */;
  input REG_READ;
  input [1:0]LORD;
  input ALU_OVERF;
  input MUL_OVERF;
  input ALU_ZERO;
  input MUL_ZERO;
  output OVERFLOW;
  output ZEROO;
endmodule
