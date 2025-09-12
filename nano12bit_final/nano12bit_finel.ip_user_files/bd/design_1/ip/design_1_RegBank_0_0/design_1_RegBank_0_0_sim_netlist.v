// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Sun May 18 11:27:03 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_RegBank_0_0/design_1_RegBank_0_0_sim_netlist.v
// Design      : design_1_RegBank_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_RegBank_0_0,RegBank,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "RegBank,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_RegBank_0_0
   (RegSel,
    Clk,
    En,
    Reset,
    Data_IN,
    Data_Bus_0,
    Data_Bus_1,
    Data_Bus_2,
    Data_Bus_3,
    Data_Bus_4,
    Data_Bus_5,
    Data_Bus_6,
    Data_Bus_7);
  input [2:0]RegSel;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Reset, FREQ_HZ 100000000, PHASE 0.000" *) input Clk;
  input En;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 Reset RST" *) (* x_interface_parameter = "XIL_INTERFACENAME Reset, POLARITY ACTIVE_LOW" *) input Reset;
  input [3:0]Data_IN;
  output [3:0]Data_Bus_0;
  output [3:0]Data_Bus_1;
  output [3:0]Data_Bus_2;
  output [3:0]Data_Bus_3;
  output [3:0]Data_Bus_4;
  output [3:0]Data_Bus_5;
  output [3:0]Data_Bus_6;
  output [3:0]Data_Bus_7;

  wire \<const0> ;
  wire Clk;
  wire [3:0]Data_Bus_1;
  wire [3:0]Data_Bus_2;
  wire [3:0]Data_Bus_3;
  wire [3:0]Data_Bus_4;
  wire [3:0]Data_Bus_5;
  wire [3:0]Data_Bus_6;
  wire [3:0]Data_Bus_7;
  wire [3:0]Data_IN;
  wire En;
  wire [2:0]RegSel;
  wire Reset;

  assign Data_Bus_0[3] = \<const0> ;
  assign Data_Bus_0[2] = \<const0> ;
  assign Data_Bus_0[1] = \<const0> ;
  assign Data_Bus_0[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_RegBank_0_0_RegBank U0
       (.Clk(Clk),
        .Data_Bus_1(Data_Bus_1),
        .Data_Bus_2(Data_Bus_2),
        .Data_Bus_3(Data_Bus_3),
        .Data_Bus_4(Data_Bus_4),
        .Data_Bus_5(Data_Bus_5),
        .Data_Bus_6(Data_Bus_6),
        .Data_Bus_7(Data_Bus_7),
        .Data_IN(Data_IN),
        .En(En),
        .RegSel(RegSel),
        .Reset(Reset));
endmodule

(* ORIG_REF_NAME = "Decoder_2_to_4" *) 
module design_1_RegBank_0_0_Decoder_2_to_4
   (regsel_signal,
    RegSel,
    En);
  output [2:0]regsel_signal;
  input [2:0]RegSel;
  input En;

  wire En;
  wire [2:0]RegSel;
  wire [2:0]regsel_signal;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \Q[3]_i_1 
       (.I0(RegSel[0]),
        .I1(En),
        .I2(RegSel[2]),
        .I3(RegSel[1]),
        .O(regsel_signal[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \Q[3]_i_1__0 
       (.I0(RegSel[0]),
        .I1(En),
        .I2(RegSel[2]),
        .I3(RegSel[1]),
        .O(regsel_signal[0]));
  LUT4 #(
    .INIT(16'h0800)) 
    \Q[3]_i_1__1 
       (.I0(RegSel[0]),
        .I1(En),
        .I2(RegSel[2]),
        .I3(RegSel[1]),
        .O(regsel_signal[2]));
endmodule

(* ORIG_REF_NAME = "Decoder_2_to_4" *) 
module design_1_RegBank_0_0_Decoder_2_to_4_6
   (regsel_signal,
    RegSel,
    En);
  output [3:0]regsel_signal;
  input [2:0]RegSel;
  input En;

  wire En;
  wire [2:0]RegSel;
  wire [3:0]regsel_signal;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \Q[3]_i_1 
       (.I0(RegSel[0]),
        .I1(RegSel[2]),
        .I2(En),
        .I3(RegSel[1]),
        .O(regsel_signal[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \Q[3]_i_1__0 
       (.I0(RegSel[0]),
        .I1(RegSel[2]),
        .I2(En),
        .I3(RegSel[1]),
        .O(regsel_signal[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    \Q[3]_i_1__1 
       (.I0(RegSel[0]),
        .I1(RegSel[2]),
        .I2(En),
        .I3(RegSel[1]),
        .O(regsel_signal[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \Q[3]_i_1__2 
       (.I0(RegSel[0]),
        .I1(RegSel[2]),
        .I2(En),
        .I3(RegSel[1]),
        .O(regsel_signal[3]));
endmodule

(* ORIG_REF_NAME = "Decoder_3_to_8" *) 
module design_1_RegBank_0_0_Decoder_3_to_8
   (regsel_signal,
    RegSel,
    En);
  output [6:0]regsel_signal;
  input [2:0]RegSel;
  input En;

  wire En;
  wire [2:0]RegSel;
  wire [6:0]regsel_signal;

  design_1_RegBank_0_0_Decoder_2_to_4 Decoder_2_to_4_0
       (.En(En),
        .RegSel(RegSel),
        .regsel_signal(regsel_signal[2:0]));
  design_1_RegBank_0_0_Decoder_2_to_4_6 Decoder_2_to_4_1
       (.En(En),
        .RegSel(RegSel),
        .regsel_signal(regsel_signal[6:3]));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg
   (Data_Bus_1,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_1;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_1;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_1[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_1[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_1[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_1[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "RegBank" *) 
module design_1_RegBank_0_0_RegBank
   (Data_Bus_1,
    Data_Bus_2,
    Data_Bus_3,
    Data_Bus_4,
    Data_Bus_5,
    Data_Bus_6,
    Data_Bus_7,
    Reset,
    Data_IN,
    Clk,
    RegSel,
    En);
  output [3:0]Data_Bus_1;
  output [3:0]Data_Bus_2;
  output [3:0]Data_Bus_3;
  output [3:0]Data_Bus_4;
  output [3:0]Data_Bus_5;
  output [3:0]Data_Bus_6;
  output [3:0]Data_Bus_7;
  input Reset;
  input [3:0]Data_IN;
  input Clk;
  input [2:0]RegSel;
  input En;

  wire Clk;
  wire [3:0]Data_Bus_1;
  wire [3:0]Data_Bus_2;
  wire [3:0]Data_Bus_3;
  wire [3:0]Data_Bus_4;
  wire [3:0]Data_Bus_5;
  wire [3:0]Data_Bus_6;
  wire [3:0]Data_Bus_7;
  wire [3:0]Data_IN;
  wire En;
  wire [2:0]RegSel;
  wire Reset;
  wire [7:1]regsel_signal;

  design_1_RegBank_0_0_Decoder_3_to_8 Decoder_3_to_8_0
       (.En(En),
        .RegSel(RegSel),
        .regsel_signal(regsel_signal));
  design_1_RegBank_0_0_Reg Reg_1
       (.Clk(Clk),
        .Data_Bus_1(Data_Bus_1),
        .Data_IN(Data_IN),
        .E(regsel_signal[1]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_0 Reg_2
       (.Clk(Clk),
        .Data_Bus_2(Data_Bus_2),
        .Data_IN(Data_IN),
        .E(regsel_signal[2]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_1 Reg_3
       (.Clk(Clk),
        .Data_Bus_3(Data_Bus_3),
        .Data_IN(Data_IN),
        .E(regsel_signal[3]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_2 Reg_4
       (.Clk(Clk),
        .Data_Bus_4(Data_Bus_4),
        .Data_IN(Data_IN),
        .E(regsel_signal[4]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_3 Reg_5
       (.Clk(Clk),
        .Data_Bus_5(Data_Bus_5),
        .Data_IN(Data_IN),
        .E(regsel_signal[5]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_4 Reg_6
       (.Clk(Clk),
        .Data_Bus_6(Data_Bus_6),
        .Data_IN(Data_IN),
        .E(regsel_signal[6]),
        .Reset(Reset));
  design_1_RegBank_0_0_Reg_5 Reg_7
       (.Clk(Clk),
        .Data_Bus_7(Data_Bus_7),
        .Data_IN(Data_IN),
        .E(regsel_signal[7]),
        .Reset(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_0
   (Data_Bus_2,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_2;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_2;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_2[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_2[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_2[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_2[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_1
   (Data_Bus_3,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_3;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_3;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_3[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_3[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_3[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_3[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_2
   (Data_Bus_4,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_4;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_4;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_4[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_4[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_4[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_4[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_3
   (Data_Bus_5,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_5;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_5;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_5[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_5[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_5[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_5[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_4
   (Data_Bus_6,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_6;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_6;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_6[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_6[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_6[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_6[3]),
        .R(Reset));
endmodule

(* ORIG_REF_NAME = "Reg" *) 
module design_1_RegBank_0_0_Reg_5
   (Data_Bus_7,
    Reset,
    E,
    Data_IN,
    Clk);
  output [3:0]Data_Bus_7;
  input Reset;
  input [0:0]E;
  input [3:0]Data_IN;
  input Clk;

  wire Clk;
  wire [3:0]Data_Bus_7;
  wire [3:0]Data_IN;
  wire [0:0]E;
  wire Reset;

  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[0]),
        .Q(Data_Bus_7[0]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[1]),
        .Q(Data_Bus_7[1]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[2]),
        .Q(Data_Bus_7[2]),
        .R(Reset));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(Clk),
        .CE(E),
        .D(Data_IN[3]),
        .Q(Data_Bus_7[3]),
        .R(Reset));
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
