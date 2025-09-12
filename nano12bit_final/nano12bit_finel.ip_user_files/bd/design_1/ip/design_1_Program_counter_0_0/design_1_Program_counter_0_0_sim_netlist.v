// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
// Date        : Sun May 18 11:25:45 2025
// Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_Program_counter_0_0/design_1_Program_counter_0_0_sim_netlist.v
// Design      : design_1_Program_counter_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_Program_counter_0_0,MY_ONE,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "MY_ONE,Vivado 2018.1" *) 
(* NotValidForBitStream *)
module design_1_Program_counter_0_0
   (Instruction_addres,
    Clk,
    jump_flag,
    jump_address,
    Reset);
  output [2:0]Instruction_addres;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Reset, FREQ_HZ 100000000, PHASE 0.000" *) input Clk;
  input jump_flag;
  input [2:0]jump_address;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 Reset RST" *) (* x_interface_parameter = "XIL_INTERFACENAME Reset, POLARITY ACTIVE_LOW" *) input Reset;

  wire Clk;
  wire [2:0]Instruction_addres;
  wire Reset;
  wire [2:0]jump_address;
  wire jump_flag;

  design_1_Program_counter_0_0_MY_ONE U0
       (.Clk(Clk),
        .Instruction_addres(Instruction_addres[2:1]),
        .Instruction_addres_0_sp_1(Instruction_addres[0]),
        .Reset(Reset),
        .jump_address(jump_address),
        .jump_flag(jump_flag));
endmodule

(* ORIG_REF_NAME = "D_FF" *) 
module design_1_Program_counter_0_0_D_FF
   (\Instruction_addres[0] ,
    Clk,
    jump_flag,
    jump_address,
    Reset);
  output \Instruction_addres[0] ;
  input Clk;
  input jump_flag;
  input [0:0]jump_address;
  input Reset;

  wire Clk;
  wire \Instruction_addres[0] ;
  wire Q_i_1_n_0;
  wire Reset;
  wire [0:0]jump_address;
  wire jump_flag;

  LUT4 #(
    .INIT(16'h00D1)) 
    Q_i_1
       (.I0(\Instruction_addres[0] ),
        .I1(jump_flag),
        .I2(jump_address),
        .I3(Reset),
        .O(Q_i_1_n_0));
  FDRE Q_reg
       (.C(Clk),
        .CE(1'b1),
        .D(Q_i_1_n_0),
        .Q(\Instruction_addres[0] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "D_FF" *) 
module design_1_Program_counter_0_0_D_FF_0
   (Instruction_addres,
    Clk,
    Q_reg_0,
    jump_flag,
    jump_address,
    Reset);
  output [0:0]Instruction_addres;
  input Clk;
  input Q_reg_0;
  input jump_flag;
  input [0:0]jump_address;
  input Reset;

  wire Clk;
  wire [0:0]Instruction_addres;
  wire Q_i_1__0_n_0;
  wire Q_reg_0;
  wire Reset;
  wire [0:0]jump_address;
  wire jump_flag;

  LUT5 #(
    .INIT(32'h0000F606)) 
    Q_i_1__0
       (.I0(Instruction_addres),
        .I1(Q_reg_0),
        .I2(jump_flag),
        .I3(jump_address),
        .I4(Reset),
        .O(Q_i_1__0_n_0));
  FDRE Q_reg
       (.C(Clk),
        .CE(1'b1),
        .D(Q_i_1__0_n_0),
        .Q(Instruction_addres),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "D_FF" *) 
module design_1_Program_counter_0_0_D_FF_1
   (Instruction_addres,
    Clk,
    Q_reg_0,
    Q_reg_1,
    jump_flag,
    jump_address,
    Reset);
  output [0:0]Instruction_addres;
  input Clk;
  input [0:0]Q_reg_0;
  input Q_reg_1;
  input jump_flag;
  input [0:0]jump_address;
  input Reset;

  wire Clk;
  wire [0:0]Instruction_addres;
  wire Q_i_1__1_n_0;
  wire [0:0]Q_reg_0;
  wire Q_reg_1;
  wire Reset;
  wire [0:0]jump_address;
  wire jump_flag;

  LUT6 #(
    .INIT(64'h00000000FF6A006A)) 
    Q_i_1__1
       (.I0(Instruction_addres),
        .I1(Q_reg_0),
        .I2(Q_reg_1),
        .I3(jump_flag),
        .I4(jump_address),
        .I5(Reset),
        .O(Q_i_1__1_n_0));
  FDRE Q_reg
       (.C(Clk),
        .CE(1'b1),
        .D(Q_i_1__1_n_0),
        .Q(Instruction_addres),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "MY_ONE" *) 
module design_1_Program_counter_0_0_MY_ONE
   (Instruction_addres_0_sp_1,
    Instruction_addres,
    jump_flag,
    jump_address,
    Reset,
    Clk);
  output Instruction_addres_0_sp_1;
  output [1:0]Instruction_addres;
  input jump_flag;
  input [2:0]jump_address;
  input Reset;
  input Clk;

  wire Clk;
  wire [1:0]Instruction_addres;
  wire Instruction_addres_0_sn_1;
  wire Reset;
  wire [2:0]jump_address;
  wire jump_flag;

  assign Instruction_addres_0_sp_1 = Instruction_addres_0_sn_1;
  design_1_Program_counter_0_0_Program_counter PC
       (.Clk(Clk),
        .Instruction_addres(Instruction_addres),
        .Instruction_addres_0_sp_1(Instruction_addres_0_sn_1),
        .Reset(Reset),
        .jump_address(jump_address),
        .jump_flag(jump_flag));
endmodule

(* ORIG_REF_NAME = "Program_counter" *) 
module design_1_Program_counter_0_0_Program_counter
   (Instruction_addres_0_sp_1,
    Instruction_addres,
    jump_flag,
    jump_address,
    Reset,
    Clk);
  output Instruction_addres_0_sp_1;
  output [1:0]Instruction_addres;
  input jump_flag;
  input [2:0]jump_address;
  input Reset;
  input Clk;

  wire Clk;
  wire [1:0]Instruction_addres;
  wire Instruction_addres_0_sn_1;
  wire Reset;
  wire [2:0]jump_address;
  wire jump_flag;

  assign Instruction_addres_0_sp_1 = Instruction_addres_0_sn_1;
  design_1_Program_counter_0_0_D_FF DFF_bit0
       (.Clk(Clk),
        .\Instruction_addres[0] (Instruction_addres_0_sn_1),
        .Reset(Reset),
        .jump_address(jump_address[0]),
        .jump_flag(jump_flag));
  design_1_Program_counter_0_0_D_FF_0 DFF_bit1
       (.Clk(Clk),
        .Instruction_addres(Instruction_addres[0]),
        .Q_reg_0(Instruction_addres_0_sn_1),
        .Reset(Reset),
        .jump_address(jump_address[1]),
        .jump_flag(jump_flag));
  design_1_Program_counter_0_0_D_FF_1 DFF_bit2
       (.Clk(Clk),
        .Instruction_addres(Instruction_addres[1]),
        .Q_reg_0(Instruction_addres[0]),
        .Q_reg_1(Instruction_addres_0_sn_1),
        .Reset(Reset),
        .jump_address(jump_address[2]),
        .jump_flag(jump_flag));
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
