//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
//Date        : Sun May 18 11:21:06 2025
//Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW" *) input Reset_0;
  output Zero_0;

  wire ALU_0_OverFlow;
  wire [3:0]ALU_0_RS_Jp;
  wire [3:0]ALU_0_SUM;
  wire ALU_0_Zero;
  wire Clk_in_0_1;
  wire [11:0]Insruction_0_1;
  wire [2:0]Program_counter_0_Instruction_addres;
  wire [3:0]RegBank_0_Data_Bus_0;
  wire [3:0]RegBank_0_Data_Bus_1;
  wire [3:0]RegBank_0_Data_Bus_2;
  wire [3:0]RegBank_0_Data_Bus_3;
  wire [3:0]RegBank_0_Data_Bus_4;
  wire [3:0]RegBank_0_Data_Bus_5;
  wire [3:0]RegBank_0_Data_Bus_6;
  wire [3:0]RegBank_0_Data_Bus_7;
  wire Reset_0_1;
  wire Slow_Clk_0_Clk_out;
  wire bit12_inc_decoder_0_AddSub_Sel;
  wire [3:0]bit12_inc_decoder_0_Imid_val;
  wire [2:0]bit12_inc_decoder_0_JumpAddres;
  wire bit12_inc_decoder_0_JumpFlag;
  wire bit12_inc_decoder_0_Lord_sel;
  wire [2:0]bit12_inc_decoder_0_RegA_Sel;
  wire [2:0]bit12_inc_decoder_0_RegB_Sel;
  wire bit12_inc_decoder_0_Reg_Master_Read_En;
  wire [2:0]bit12_inc_decoder_0_Reg_read_EN;
  wire [3:0]way2_4bit_MUX_0_Reg_write_data;

  assign Clk_in_0_1 = Clk_in_0;
  assign Data_Bus_7_0[3:0] = RegBank_0_Data_Bus_7;
  assign Insruction_0_1 = Insruction_0[11:0];
  assign Instruction_addres_0[2:0] = Program_counter_0_Instruction_addres;
  assign OverFlow_0 = ALU_0_OverFlow;
  assign Reset_0_1 = Reset_0;
  assign Zero_0 = ALU_0_Zero;
  design_1_ALU_0_0 ALU_0
       (.C_in(bit12_inc_decoder_0_AddSub_Sel),
        .OverFlow(ALU_0_OverFlow),
        .RS_Jp(ALU_0_RS_Jp),
        .R_0(RegBank_0_Data_Bus_0),
        .R_1(RegBank_0_Data_Bus_1),
        .R_2(RegBank_0_Data_Bus_2),
        .R_3(RegBank_0_Data_Bus_3),
        .R_4(RegBank_0_Data_Bus_4),
        .R_5(RegBank_0_Data_Bus_5),
        .R_6(RegBank_0_Data_Bus_6),
        .R_7(RegBank_0_Data_Bus_7),
        .RegSel_A(bit12_inc_decoder_0_RegA_Sel),
        .RegSel_B(bit12_inc_decoder_0_RegB_Sel),
        .SUM(ALU_0_SUM),
        .Zero(ALU_0_Zero));
  design_1_Program_counter_0_0 Program_counter_0
       (.Clk(Slow_Clk_0_Clk_out),
        .Instruction_addres(Program_counter_0_Instruction_addres),
        .Reset(Reset_0_1),
        .jump_address(bit12_inc_decoder_0_JumpAddres),
        .jump_flag(bit12_inc_decoder_0_JumpFlag));
  design_1_RegBank_0_0 RegBank_0
       (.Clk(Slow_Clk_0_Clk_out),
        .Data_Bus_0(RegBank_0_Data_Bus_0),
        .Data_Bus_1(RegBank_0_Data_Bus_1),
        .Data_Bus_2(RegBank_0_Data_Bus_2),
        .Data_Bus_3(RegBank_0_Data_Bus_3),
        .Data_Bus_4(RegBank_0_Data_Bus_4),
        .Data_Bus_5(RegBank_0_Data_Bus_5),
        .Data_Bus_6(RegBank_0_Data_Bus_6),
        .Data_Bus_7(RegBank_0_Data_Bus_7),
        .Data_IN(way2_4bit_MUX_0_Reg_write_data),
        .En(bit12_inc_decoder_0_Reg_Master_Read_En),
        .RegSel(bit12_inc_decoder_0_Reg_read_EN),
        .Reset(Reset_0_1));
  design_1_Slow_Clk_0_0 Slow_Clk_0
       (.Clk_in(Clk_in_0_1),
        .Clk_out(Slow_Clk_0_Clk_out));
  design_1_bit12_inc_decoder_0_0 bit12_inc_decoder_0
       (.AddSub_Sel(bit12_inc_decoder_0_AddSub_Sel),
        .ChekZero(ALU_0_RS_Jp),
        .Imid_val(bit12_inc_decoder_0_Imid_val),
        .Insruction(Insruction_0_1),
        .JumpAddres(bit12_inc_decoder_0_JumpAddres),
        .JumpFlag(bit12_inc_decoder_0_JumpFlag),
        .Lord_sel(bit12_inc_decoder_0_Lord_sel),
        .RegA_Sel(bit12_inc_decoder_0_RegA_Sel),
        .RegB_Sel(bit12_inc_decoder_0_RegB_Sel),
        .Reg_Master_Read_En(bit12_inc_decoder_0_Reg_Master_Read_En),
        .Reg_read_EN(bit12_inc_decoder_0_Reg_read_EN));
  design_1_way2_4bit_MUX_0_0 way2_4bit_MUX_0
       (.ALU_Ans(ALU_0_SUM),
        .Imidiate_wal(bit12_inc_decoder_0_Imid_val),
        .Load_sel(bit12_inc_decoder_0_Lord_sel),
        .Reg_write_data(way2_4bit_MUX_0_Reg_write_data));
endmodule
