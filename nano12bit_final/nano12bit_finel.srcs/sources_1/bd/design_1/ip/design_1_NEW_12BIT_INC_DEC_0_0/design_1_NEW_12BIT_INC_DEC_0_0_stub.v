// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon Jun  2 20:42:29 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               e:/Vivado/nano12bit_final/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_NEW_12BIT_INC_DEC_0_0/design_1_NEW_12BIT_INC_DEC_0_0_stub.v
// Design      : design_1_NEW_12BIT_INC_DEC_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "NEW_12BIT_INC_DEC,Vivado 2018.1" *)
module design_1_NEW_12BIT_INC_DEC_0_0(Reg_read_EN, Lord_sel, Imid_val, RegA_Sel, 
  RegB_Sel, AddSub_Sel, Reg_Master_Read_En, ChekZero, Insruction, JumpFlag, JumpAddres)
/* synthesis syn_black_box black_box_pad_pin="Reg_read_EN[2:0],Lord_sel,Imid_val[3:0],RegA_Sel[2:0],RegB_Sel[2:0],AddSub_Sel,Reg_Master_Read_En,ChekZero[3:0],Insruction[11:0],JumpFlag,JumpAddres[2:0]" */;
  output [2:0]Reg_read_EN;
  output Lord_sel;
  output [3:0]Imid_val;
  output [2:0]RegA_Sel;
  output [2:0]RegB_Sel;
  output AddSub_Sel;
  output Reg_Master_Read_En;
  input [3:0]ChekZero;
  input [11:0]Insruction;
  output JumpFlag;
  output [2:0]JumpAddres;
endmodule
