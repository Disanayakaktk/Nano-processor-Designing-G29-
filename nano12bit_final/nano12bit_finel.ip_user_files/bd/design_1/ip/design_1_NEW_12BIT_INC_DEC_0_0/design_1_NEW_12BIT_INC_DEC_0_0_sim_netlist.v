// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon Jun  2 20:42:29 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               e:/Vivado/nano12bit_final/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_NEW_12BIT_INC_DEC_0_0/design_1_NEW_12BIT_INC_DEC_0_0_sim_netlist.v
// Design      : design_1_NEW_12BIT_INC_DEC_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_NEW_12BIT_INC_DEC_0_0,NEW_12BIT_INC_DEC,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "NEW_12BIT_INC_DEC,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_NEW_12BIT_INC_DEC_0_0
   (Reg_read_EN,
    Lord_sel,
    Imid_val,
    RegA_Sel,
    RegB_Sel,
    AddSub_Sel,
    Reg_Master_Read_En,
    ChekZero,
    Insruction,
    JumpFlag,
    JumpAddres);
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

  wire [3:0]ChekZero;
  wire [11:0]Insruction;
  wire JumpFlag;
  wire Reg_Master_Read_En;

  assign AddSub_Sel = Insruction[10];
  assign Imid_val[3:0] = Insruction[3:0];
  assign JumpAddres[2:0] = Insruction[2:0];
  assign Lord_sel = Insruction[11];
  assign RegA_Sel[2:0] = Insruction[9:7];
  assign RegB_Sel[2:0] = Insruction[6:4];
  assign Reg_read_EN[2:0] = Insruction[9:7];
  LUT2 #(
    .INIT(4'h7)) 
    Reg_Master_Read_En_INST_0
       (.I0(Insruction[10]),
        .I1(Insruction[11]),
        .O(Reg_Master_Read_En));
  design_1_NEW_12BIT_INC_DEC_0_0_NEW_12BIT_INC_DEC U0
       (.ChekZero(ChekZero),
        .Insruction(Insruction[11:10]),
        .JumpFlag(JumpFlag));
endmodule

(* ORIG_REF_NAME = "NEW_12BIT_INC_DEC" *) 
module design_1_NEW_12BIT_INC_DEC_0_0_NEW_12BIT_INC_DEC
   (JumpFlag,
    ChekZero,
    Insruction);
  output JumpFlag;
  input [3:0]ChekZero;
  input [1:0]Insruction;

  wire [3:0]ChekZero;
  wire [1:0]Insruction;
  wire JumpFlag;

  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \/i_ 
       (.I0(ChekZero[0]),
        .I1(ChekZero[1]),
        .I2(Insruction[0]),
        .I3(Insruction[1]),
        .I4(ChekZero[3]),
        .I5(ChekZero[2]),
        .O(JumpFlag));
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
