-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 13:54:35 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ ALU_0_stub.vhdl
-- Design      : ALU_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    R_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_4 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_5 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_6 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_7 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    RegSel_A : in STD_LOGIC_VECTOR ( 2 downto 0 );
    RegSel_B : in STD_LOGIC_VECTOR ( 2 downto 0 );
    C_in : in STD_LOGIC;
    SUM : out STD_LOGIC_VECTOR ( 3 downto 0 );
    ans_mul : out STD_LOGIC_VECTOR ( 3 downto 0 );
    OverFlow : out STD_LOGIC;
    OverFlow_mul : out STD_LOGIC;
    Zero : out STD_LOGIC;
    Zero_mul : out STD_LOGIC;
    RS_Jp : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "R_0[3:0],R_1[3:0],R_2[3:0],R_3[3:0],R_4[3:0],R_5[3:0],R_6[3:0],R_7[3:0],RegSel_A[2:0],RegSel_B[2:0],C_in,SUM[3:0],ans_mul[3:0],OverFlow,OverFlow_mul,Zero,Zero_mul,RS_Jp[3:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "ALU,Vivado 2018.1";
begin
end;
