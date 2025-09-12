// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon May 26 14:12:14 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_MUX_OVERF_0_0/design_1_MUX_OVERF_0_0_sim_netlist.v
// Design      : design_1_MUX_OVERF_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_MUX_OVERF_0_0,MUX_OVERF,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "MUX_OVERF,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_MUX_OVERF_0_0
   (REG_READ,
    LORD,
    ALU_OVERF,
    MUL_OVERF,
    ALU_ZERO,
    MUL_ZERO,
    OVERFLOW,
    ZEROO);
  input REG_READ;
  input [1:0]LORD;
  input ALU_OVERF;
  input MUL_OVERF;
  input ALU_ZERO;
  input MUL_ZERO;
  output OVERFLOW;
  output ZEROO;

  wire ALU_OVERF;
  wire ALU_ZERO;
  wire [1:0]LORD;
  wire MUL_OVERF;
  wire MUL_ZERO;
  wire OVERFLOW;
  wire REG_READ;
  wire ZEROO;

  LUT5 #(
    .INIT(32'hA8080808)) 
    OVERFLOW_INST_0
       (.I0(REG_READ),
        .I1(ALU_OVERF),
        .I2(LORD[0]),
        .I3(MUL_OVERF),
        .I4(LORD[1]),
        .O(OVERFLOW));
  LUT5 #(
    .INIT(32'hA8080808)) 
    ZEROO_INST_0
       (.I0(REG_READ),
        .I1(ALU_ZERO),
        .I2(LORD[0]),
        .I3(MUL_ZERO),
        .I4(LORD[1]),
        .O(ZEROO));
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
