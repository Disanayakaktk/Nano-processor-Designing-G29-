// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Mon May 26 14:10:47 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_ALU_0_1/design_1_ALU_0_1_sim_netlist.v
// Design      : design_1_ALU_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ALU_0_1,ALU,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "ALU,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_ALU_0_1
   (R_0,
    R_1,
    R_2,
    R_3,
    R_4,
    R_5,
    R_6,
    R_7,
    RegSel_A,
    RegSel_B,
    C_in,
    SUM,
    ans_mul,
    OverFlow,
    OverFlow_mul,
    Zero,
    Zero_mul,
    RS_Jp);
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
  output [3:0]ans_mul;
  output OverFlow;
  output OverFlow_mul;
  output Zero;
  output Zero_mul;
  output [3:0]RS_Jp;

  wire C_in;
  wire OverFlow;
  wire OverFlow_mul;
  wire OverFlow_mul_INST_0_i_1_n_0;
  wire OverFlow_mul_INST_0_i_2_n_0;
  wire OverFlow_mul_INST_0_i_3_n_0;
  wire OverFlow_mul_INST_0_i_4_n_0;
  wire [3:0]RS_Jp;
  wire \RS_Jp[0]_INST_0_i_1_n_0 ;
  wire \RS_Jp[0]_INST_0_i_2_n_0 ;
  wire \RS_Jp[1]_INST_0_i_1_n_0 ;
  wire \RS_Jp[1]_INST_0_i_2_n_0 ;
  wire \RS_Jp[2]_INST_0_i_1_n_0 ;
  wire \RS_Jp[2]_INST_0_i_2_n_0 ;
  wire \RS_Jp[3]_INST_0_i_1_n_0 ;
  wire \RS_Jp[3]_INST_0_i_2_n_0 ;
  wire [3:0]R_0;
  wire [3:0]R_1;
  wire [3:0]R_2;
  wire [3:0]R_3;
  wire [3:0]R_4;
  wire [3:0]R_5;
  wire [3:0]R_6;
  wire [3:0]R_7;
  wire [2:0]RegSel_A;
  wire [2:0]RegSel_B;
  wire [3:0]SUM;
  wire \SUM[0]_INST_0_i_1_n_0 ;
  wire \SUM[0]_INST_0_i_2_n_0 ;
  wire \SUM[0]_INST_0_i_3_n_0 ;
  wire \SUM[1]_INST_0_i_1_n_0 ;
  wire \SUM[3]_INST_0_i_10_n_0 ;
  wire \SUM[3]_INST_0_i_1_n_0 ;
  wire \SUM[3]_INST_0_i_2_n_0 ;
  wire \SUM[3]_INST_0_i_3_n_0 ;
  wire \SUM[3]_INST_0_i_4_n_0 ;
  wire \SUM[3]_INST_0_i_5_n_0 ;
  wire \SUM[3]_INST_0_i_6_n_0 ;
  wire \SUM[3]_INST_0_i_7_n_0 ;
  wire \SUM[3]_INST_0_i_8_n_0 ;
  wire \SUM[3]_INST_0_i_9_n_0 ;
  wire Zero;
  wire Zero_INST_0_i_1_n_0;
  wire Zero_INST_0_i_2_n_0;
  wire Zero_INST_0_i_3_n_0;
  wire Zero_mul;
  wire Zero_mul_INST_0_i_1_n_0;
  wire Zero_mul_INST_0_i_2_n_0;
  wire Zero_mul_INST_0_i_3_n_0;

  LUT6 #(
    .INIT(64'h002B8EFF2BFF008E)) 
    OverFlow_INST_0
       (.I0(\SUM[3]_INST_0_i_2_n_0 ),
        .I1(RS_Jp[2]),
        .I2(\SUM[3]_INST_0_i_1_n_0 ),
        .I3(\SUM[3]_INST_0_i_3_n_0 ),
        .I4(C_in),
        .I5(RS_Jp[3]),
        .O(OverFlow));
  LUT6 #(
    .INIT(64'hFFFFFFFFEF100000)) 
    OverFlow_mul_INST_0
       (.I0(OverFlow_mul_INST_0_i_1_n_0),
        .I1(\SUM[3]_INST_0_i_1_n_0 ),
        .I2(RS_Jp[0]),
        .I3(OverFlow_mul_INST_0_i_2_n_0),
        .I4(OverFlow_mul_INST_0_i_3_n_0),
        .I5(OverFlow_mul_INST_0_i_4_n_0),
        .O(OverFlow_mul));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h55953F3F)) 
    OverFlow_mul_INST_0_i_1
       (.I0(RS_Jp[2]),
        .I1(RS_Jp[1]),
        .I2(\SUM[3]_INST_0_i_6_n_0 ),
        .I3(RS_Jp[0]),
        .I4(\SUM[0]_INST_0_i_1_n_0 ),
        .O(OverFlow_mul_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'h5060A0A0A0A0A0A0)) 
    OverFlow_mul_INST_0_i_2
       (.I0(RS_Jp[3]),
        .I1(RS_Jp[0]),
        .I2(\SUM[0]_INST_0_i_1_n_0 ),
        .I3(RS_Jp[2]),
        .I4(RS_Jp[1]),
        .I5(\SUM[3]_INST_0_i_6_n_0 ),
        .O(OverFlow_mul_INST_0_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8788)) 
    OverFlow_mul_INST_0_i_3
       (.I0(\SUM[3]_INST_0_i_6_n_0 ),
        .I1(RS_Jp[2]),
        .I2(\SUM[3]_INST_0_i_1_n_0 ),
        .I3(RS_Jp[1]),
        .O(OverFlow_mul_INST_0_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFF55FF44FC44FC)) 
    OverFlow_mul_INST_0_i_4
       (.I0(\SUM[3]_INST_0_i_1_n_0 ),
        .I1(RS_Jp[2]),
        .I2(RS_Jp[1]),
        .I3(\SUM[3]_INST_0_i_3_n_0 ),
        .I4(\SUM[3]_INST_0_i_6_n_0 ),
        .I5(RS_Jp[3]),
        .O(OverFlow_mul_INST_0_i_4_n_0));
  MUXF7 \RS_Jp[0]_INST_0 
       (.I0(\RS_Jp[0]_INST_0_i_1_n_0 ),
        .I1(\RS_Jp[0]_INST_0_i_2_n_0 ),
        .O(RS_Jp[0]),
        .S(RegSel_A[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[0]_INST_0_i_1 
       (.I0(R_3[0]),
        .I1(R_2[0]),
        .I2(RegSel_A[1]),
        .I3(R_1[0]),
        .I4(RegSel_A[0]),
        .I5(R_0[0]),
        .O(\RS_Jp[0]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[0]_INST_0_i_2 
       (.I0(R_7[0]),
        .I1(R_6[0]),
        .I2(RegSel_A[1]),
        .I3(R_5[0]),
        .I4(RegSel_A[0]),
        .I5(R_4[0]),
        .O(\RS_Jp[0]_INST_0_i_2_n_0 ));
  MUXF7 \RS_Jp[1]_INST_0 
       (.I0(\RS_Jp[1]_INST_0_i_1_n_0 ),
        .I1(\RS_Jp[1]_INST_0_i_2_n_0 ),
        .O(RS_Jp[1]),
        .S(RegSel_A[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[1]_INST_0_i_1 
       (.I0(R_3[1]),
        .I1(R_2[1]),
        .I2(RegSel_A[1]),
        .I3(R_1[1]),
        .I4(RegSel_A[0]),
        .I5(R_0[1]),
        .O(\RS_Jp[1]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[1]_INST_0_i_2 
       (.I0(R_7[1]),
        .I1(R_6[1]),
        .I2(RegSel_A[1]),
        .I3(R_5[1]),
        .I4(RegSel_A[0]),
        .I5(R_4[1]),
        .O(\RS_Jp[1]_INST_0_i_2_n_0 ));
  MUXF7 \RS_Jp[2]_INST_0 
       (.I0(\RS_Jp[2]_INST_0_i_1_n_0 ),
        .I1(\RS_Jp[2]_INST_0_i_2_n_0 ),
        .O(RS_Jp[2]),
        .S(RegSel_A[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[2]_INST_0_i_1 
       (.I0(R_3[2]),
        .I1(R_2[2]),
        .I2(RegSel_A[1]),
        .I3(R_1[2]),
        .I4(RegSel_A[0]),
        .I5(R_0[2]),
        .O(\RS_Jp[2]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[2]_INST_0_i_2 
       (.I0(R_7[2]),
        .I1(R_6[2]),
        .I2(RegSel_A[1]),
        .I3(R_5[2]),
        .I4(RegSel_A[0]),
        .I5(R_4[2]),
        .O(\RS_Jp[2]_INST_0_i_2_n_0 ));
  MUXF7 \RS_Jp[3]_INST_0 
       (.I0(\RS_Jp[3]_INST_0_i_1_n_0 ),
        .I1(\RS_Jp[3]_INST_0_i_2_n_0 ),
        .O(RS_Jp[3]),
        .S(RegSel_A[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[3]_INST_0_i_1 
       (.I0(R_3[3]),
        .I1(R_2[3]),
        .I2(RegSel_A[1]),
        .I3(R_1[3]),
        .I4(RegSel_A[0]),
        .I5(R_0[3]),
        .O(\RS_Jp[3]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \RS_Jp[3]_INST_0_i_2 
       (.I0(R_7[3]),
        .I1(R_6[3]),
        .I2(RegSel_A[1]),
        .I3(R_5[3]),
        .I4(RegSel_A[0]),
        .I5(R_4[3]),
        .O(\RS_Jp[3]_INST_0_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \SUM[0]_INST_0 
       (.I0(\SUM[0]_INST_0_i_1_n_0 ),
        .I1(RS_Jp[0]),
        .O(SUM[0]));
  MUXF7 \SUM[0]_INST_0_i_1 
       (.I0(\SUM[0]_INST_0_i_2_n_0 ),
        .I1(\SUM[0]_INST_0_i_3_n_0 ),
        .O(\SUM[0]_INST_0_i_1_n_0 ),
        .S(RegSel_B[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \SUM[0]_INST_0_i_2 
       (.I0(R_3[0]),
        .I1(R_2[0]),
        .I2(RegSel_B[1]),
        .I3(R_1[0]),
        .I4(RegSel_B[0]),
        .I5(R_0[0]),
        .O(\SUM[0]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \SUM[0]_INST_0_i_3 
       (.I0(R_7[0]),
        .I1(R_6[0]),
        .I2(RegSel_B[1]),
        .I3(R_5[0]),
        .I4(RegSel_B[0]),
        .I5(R_4[0]),
        .O(\SUM[0]_INST_0_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \SUM[1]_INST_0 
       (.I0(\SUM[1]_INST_0_i_1_n_0 ),
        .O(SUM[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hD2782D87)) 
    \SUM[1]_INST_0_i_1 
       (.I0(RS_Jp[0]),
        .I1(\SUM[0]_INST_0_i_1_n_0 ),
        .I2(\SUM[3]_INST_0_i_6_n_0 ),
        .I3(C_in),
        .I4(RS_Jp[1]),
        .O(\SUM[1]_INST_0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \SUM[2]_INST_0 
       (.I0(\SUM[3]_INST_0_i_2_n_0 ),
        .I1(C_in),
        .I2(RS_Jp[2]),
        .I3(\SUM[3]_INST_0_i_1_n_0 ),
        .O(SUM[2]));
  LUT6 #(
    .INIT(64'h718E2BD48E71D42B)) 
    \SUM[3]_INST_0 
       (.I0(\SUM[3]_INST_0_i_1_n_0 ),
        .I1(RS_Jp[2]),
        .I2(\SUM[3]_INST_0_i_2_n_0 ),
        .I3(\SUM[3]_INST_0_i_3_n_0 ),
        .I4(C_in),
        .I5(RS_Jp[3]),
        .O(SUM[3]));
  MUXF7 \SUM[3]_INST_0_i_1 
       (.I0(\SUM[3]_INST_0_i_4_n_0 ),
        .I1(\SUM[3]_INST_0_i_5_n_0 ),
        .O(\SUM[3]_INST_0_i_1_n_0 ),
        .S(RegSel_B[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \SUM[3]_INST_0_i_10 
       (.I0(R_7[1]),
        .I1(R_6[1]),
        .I2(RegSel_B[1]),
        .I3(R_5[1]),
        .I4(RegSel_B[0]),
        .I5(R_4[1]),
        .O(\SUM[3]_INST_0_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hBFF808B0)) 
    \SUM[3]_INST_0_i_2 
       (.I0(\SUM[0]_INST_0_i_1_n_0 ),
        .I1(RS_Jp[0]),
        .I2(C_in),
        .I3(RS_Jp[1]),
        .I4(\SUM[3]_INST_0_i_6_n_0 ),
        .O(\SUM[3]_INST_0_i_2_n_0 ));
  MUXF7 \SUM[3]_INST_0_i_3 
       (.I0(\SUM[3]_INST_0_i_7_n_0 ),
        .I1(\SUM[3]_INST_0_i_8_n_0 ),
        .O(\SUM[3]_INST_0_i_3_n_0 ),
        .S(RegSel_B[2]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \SUM[3]_INST_0_i_4 
       (.I0(R_3[2]),
        .I1(R_2[2]),
        .I2(RegSel_B[1]),
        .I3(R_1[2]),
        .I4(RegSel_B[0]),
        .I5(R_0[2]),
        .O(\SUM[3]_INST_0_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \SUM[3]_INST_0_i_5 
       (.I0(R_7[2]),
        .I1(R_6[2]),
        .I2(RegSel_B[1]),
        .I3(R_5[2]),
        .I4(RegSel_B[0]),
        .I5(R_4[2]),
        .O(\SUM[3]_INST_0_i_5_n_0 ));
  MUXF7 \SUM[3]_INST_0_i_6 
       (.I0(\SUM[3]_INST_0_i_9_n_0 ),
        .I1(\SUM[3]_INST_0_i_10_n_0 ),
        .O(\SUM[3]_INST_0_i_6_n_0 ),
        .S(RegSel_B[2]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \SUM[3]_INST_0_i_7 
       (.I0(R_3[3]),
        .I1(R_2[3]),
        .I2(RegSel_B[1]),
        .I3(R_1[3]),
        .I4(RegSel_B[0]),
        .I5(R_0[3]),
        .O(\SUM[3]_INST_0_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \SUM[3]_INST_0_i_8 
       (.I0(R_7[3]),
        .I1(R_6[3]),
        .I2(RegSel_B[1]),
        .I3(R_5[3]),
        .I4(RegSel_B[0]),
        .I5(R_4[3]),
        .O(\SUM[3]_INST_0_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \SUM[3]_INST_0_i_9 
       (.I0(R_3[1]),
        .I1(R_2[1]),
        .I2(RegSel_B[1]),
        .I3(R_1[1]),
        .I4(RegSel_B[0]),
        .I5(R_0[1]),
        .O(\SUM[3]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0008800080000080)) 
    Zero_INST_0
       (.I0(\SUM[1]_INST_0_i_1_n_0 ),
        .I1(Zero_INST_0_i_1_n_0),
        .I2(Zero_INST_0_i_2_n_0),
        .I3(\SUM[3]_INST_0_i_2_n_0 ),
        .I4(Zero_INST_0_i_3_n_0),
        .I5(\SUM[3]_INST_0_i_1_n_0 ),
        .O(Zero));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h9)) 
    Zero_INST_0_i_1
       (.I0(RS_Jp[0]),
        .I1(\SUM[0]_INST_0_i_1_n_0 ),
        .O(Zero_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h69)) 
    Zero_INST_0_i_2
       (.I0(RS_Jp[3]),
        .I1(C_in),
        .I2(\SUM[3]_INST_0_i_3_n_0 ),
        .O(Zero_INST_0_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h9)) 
    Zero_INST_0_i_3
       (.I0(C_in),
        .I1(RS_Jp[2]),
        .O(Zero_INST_0_i_3_n_0));
  LUT6 #(
    .INIT(64'h0096000000000069)) 
    Zero_mul_INST_0
       (.I0(OverFlow_mul_INST_0_i_3_n_0),
        .I1(OverFlow_mul_INST_0_i_2_n_0),
        .I2(Zero_mul_INST_0_i_1_n_0),
        .I3(Zero_mul_INST_0_i_2_n_0),
        .I4(Zero_mul_INST_0_i_3_n_0),
        .I5(OverFlow_mul_INST_0_i_1_n_0),
        .O(Zero_mul));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hB)) 
    Zero_mul_INST_0_i_1
       (.I0(\SUM[3]_INST_0_i_3_n_0 ),
        .I1(RS_Jp[0]),
        .O(Zero_mul_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hECE0)) 
    Zero_mul_INST_0_i_2
       (.I0(RS_Jp[1]),
        .I1(RS_Jp[0]),
        .I2(\SUM[0]_INST_0_i_1_n_0 ),
        .I3(\SUM[3]_INST_0_i_6_n_0 ),
        .O(Zero_mul_INST_0_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'hB)) 
    Zero_mul_INST_0_i_3
       (.I0(\SUM[3]_INST_0_i_1_n_0 ),
        .I1(RS_Jp[0]),
        .O(Zero_mul_INST_0_i_3_n_0));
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
