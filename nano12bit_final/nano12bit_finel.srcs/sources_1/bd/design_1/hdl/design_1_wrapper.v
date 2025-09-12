//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
//Date        : Sun May 18 11:21:06 2025
//Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (Clk_in_0,
    Data_Bus_7_0,
    Insruction_0,
    Instruction_addres_0,
    OverFlow_0,
    Reset_0,
    Zero_0);
  input Clk_in_0;
  output [3:0]Data_Bus_7_0;
  input [11:0]Insruction_0;
  output [2:0]Instruction_addres_0;
  output OverFlow_0;
  input Reset_0;
  output Zero_0;

  wire Clk_in_0;
  wire [3:0]Data_Bus_7_0;
  wire [11:0]Insruction_0;
  wire [2:0]Instruction_addres_0;
  wire OverFlow_0;
  wire Reset_0;
  wire Zero_0;

  design_1 design_1_i
       (.Clk_in_0(Clk_in_0),
        .Data_Bus_7_0(Data_Bus_7_0),
        .Insruction_0(Insruction_0),
        .Instruction_addres_0(Instruction_addres_0),
        .OverFlow_0(OverFlow_0),
        .Reset_0(Reset_0),
        .Zero_0(Zero_0));
endmodule
