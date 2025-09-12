// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon May 26 14:10:47 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_way3_4bit_MUX_0_0/design_1_way3_4bit_MUX_0_0_sim_netlist.v
// Design      : design_1_way3_4bit_MUX_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_way3_4bit_MUX_0_0,way3_4bit_MUX,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "way3_4bit_MUX,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_way3_4bit_MUX_0_0
   (Imidiate_wal,
    ALU_Ans,
    MUL_Ans,
    Load_sel,
    Reg_write_data);
  input [3:0]Imidiate_wal;
  input [3:0]ALU_Ans;
  input [3:0]MUL_Ans;
  input [1:0]Load_sel;
  output [3:0]Reg_write_data;

  wire [3:0]ALU_Ans;
  wire [3:0]Imidiate_wal;
  wire [1:0]Load_sel;
  wire [3:0]MUL_Ans;
  wire [3:0]Reg_write_data;

  design_1_way3_4bit_MUX_0_0_way3_4bit_MUX U0
       (.ALU_Ans(ALU_Ans),
        .Imidiate_wal(Imidiate_wal),
        .Load_sel(Load_sel),
        .MUL_Ans(MUL_Ans),
        .Reg_write_data(Reg_write_data));
endmodule

(* ORIG_REF_NAME = "way3_4bit_MUX" *) 
module design_1_way3_4bit_MUX_0_0_way3_4bit_MUX
   (Reg_write_data,
    Imidiate_wal,
    ALU_Ans,
    Load_sel,
    MUL_Ans);
  output [3:0]Reg_write_data;
  input [3:0]Imidiate_wal;
  input [3:0]ALU_Ans;
  input [1:0]Load_sel;
  input [3:0]MUL_Ans;

  wire [3:0]ALU_Ans;
  wire [3:0]Imidiate_wal;
  wire [1:0]Load_sel;
  wire [3:0]MUL_Ans;
  wire [3:0]Reg_write_data;

  LUT5 #(
    .INIT(32'hFCAC0CAC)) 
    \Reg_write_data[0]_INST_0 
       (.I0(Imidiate_wal[0]),
        .I1(ALU_Ans[0]),
        .I2(Load_sel[0]),
        .I3(Load_sel[1]),
        .I4(MUL_Ans[0]),
        .O(Reg_write_data[0]));
  LUT5 #(
    .INIT(32'hFCAC0CAC)) 
    \Reg_write_data[1]_INST_0 
       (.I0(Imidiate_wal[1]),
        .I1(ALU_Ans[1]),
        .I2(Load_sel[0]),
        .I3(Load_sel[1]),
        .I4(MUL_Ans[1]),
        .O(Reg_write_data[1]));
  LUT5 #(
    .INIT(32'hFCAC0CAC)) 
    \Reg_write_data[2]_INST_0 
       (.I0(Imidiate_wal[2]),
        .I1(ALU_Ans[2]),
        .I2(Load_sel[0]),
        .I3(Load_sel[1]),
        .I4(MUL_Ans[2]),
        .O(Reg_write_data[2]));
  LUT5 #(
    .INIT(32'hFCAC0CAC)) 
    \Reg_write_data[3]_INST_0 
       (.I0(Imidiate_wal[3]),
        .I1(ALU_Ans[3]),
        .I2(Load_sel[0]),
        .I3(Load_sel[1]),
        .I4(MUL_Ans[3]),
        .O(Reg_write_data[3]));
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
