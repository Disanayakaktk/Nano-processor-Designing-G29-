// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Sat May 17 23:26:50 2025
// Host        : DESKTOP-KNQFSEA running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/acer/Downloads/Nanoprocessor
//               project/4-bit_adder/4-bit_adder.srcs/sources_1/ip/ALU_2Mux_0/ALU_2Mux_0_stub.v}
// Design      : ALU_2Mux_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "ALU_2Mux,Vivado 2018.2" *)
module ALU_2Mux_0(R_0, R_1, R_2, R_3, R_4, R_5, R_6, R_7, RegSel_A, RegSel_B, 
  C_in, SUM, OverFlow, Zero, RS_Jp)
/* synthesis syn_black_box black_box_pad_pin="R_0[3:0],R_1[3:0],R_2[3:0],R_3[3:0],R_4[3:0],R_5[3:0],R_6[3:0],R_7[3:0],RegSel_A[2:0],RegSel_B[2:0],C_in,SUM[3:0],OverFlow,Zero,RS_Jp[3:0]" */;
  input [3:0]R_0;
  input [3:0]R_1;
  input [3:0]R_2;
  input [3:0]R_3;
  input [3:0]R_4;
  input [3:0]R_5;
  input [3:0]R_6;
  input [3:0]R_7;
  input [2:0]RegSel_A;
  input [2:0]RegSel_B;
  input C_in;
  output [3:0]SUM;
  output OverFlow;
  output Zero;
  output [3:0]RS_Jp;
endmodule
