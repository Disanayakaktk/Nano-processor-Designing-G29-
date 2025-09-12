-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 13:54:35 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ ALU_0_sim_netlist.vhdl
-- Design      : ALU_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "ALU_0,ALU,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "ALU,Vivado 2018.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal OverFlow_mul_INST_0_i_1_n_0 : STD_LOGIC;
  signal OverFlow_mul_INST_0_i_2_n_0 : STD_LOGIC;
  signal OverFlow_mul_INST_0_i_3_n_0 : STD_LOGIC;
  signal OverFlow_mul_INST_0_i_4_n_0 : STD_LOGIC;
  signal \^rs_jp\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \RS_Jp[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[1]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \SUM[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \SUM[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \SUM[0]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \SUM[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_10_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal Zero_INST_0_i_1_n_0 : STD_LOGIC;
  signal Zero_INST_0_i_2_n_0 : STD_LOGIC;
  signal Zero_INST_0_i_3_n_0 : STD_LOGIC;
  signal Zero_mul_INST_0_i_1_n_0 : STD_LOGIC;
  signal Zero_mul_INST_0_i_2_n_0 : STD_LOGIC;
  signal Zero_mul_INST_0_i_3_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of OverFlow_mul_INST_0_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of OverFlow_mul_INST_0_i_3 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \SUM[1]_INST_0_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \SUM[3]_INST_0_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of Zero_INST_0_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of Zero_INST_0_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of Zero_INST_0_i_3 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of Zero_mul_INST_0_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of Zero_mul_INST_0_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of Zero_mul_INST_0_i_3 : label is "soft_lutpair4";
begin
  RS_Jp(3 downto 0) <= \^rs_jp\(3 downto 0);
  ans_mul(0) <= 'Z';
  ans_mul(1) <= 'Z';
  ans_mul(2) <= 'Z';
  ans_mul(3) <= 'Z';
OverFlow_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"002B8EFF2BFF008E"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_2_n_0\,
      I1 => \^rs_jp\(2),
      I2 => \SUM[3]_INST_0_i_1_n_0\,
      I3 => \SUM[3]_INST_0_i_3_n_0\,
      I4 => C_in,
      I5 => \^rs_jp\(3),
      O => OverFlow
    );
OverFlow_mul_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEF100000"
    )
        port map (
      I0 => OverFlow_mul_INST_0_i_1_n_0,
      I1 => \SUM[3]_INST_0_i_1_n_0\,
      I2 => \^rs_jp\(0),
      I3 => OverFlow_mul_INST_0_i_2_n_0,
      I4 => OverFlow_mul_INST_0_i_3_n_0,
      I5 => OverFlow_mul_INST_0_i_4_n_0,
      O => OverFlow_mul
    );
OverFlow_mul_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55953F3F"
    )
        port map (
      I0 => \^rs_jp\(2),
      I1 => \^rs_jp\(1),
      I2 => \SUM[3]_INST_0_i_6_n_0\,
      I3 => \^rs_jp\(0),
      I4 => \SUM[0]_INST_0_i_1_n_0\,
      O => OverFlow_mul_INST_0_i_1_n_0
    );
OverFlow_mul_INST_0_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5060A0A0A0A0A0A0"
    )
        port map (
      I0 => \^rs_jp\(3),
      I1 => \^rs_jp\(0),
      I2 => \SUM[0]_INST_0_i_1_n_0\,
      I3 => \^rs_jp\(2),
      I4 => \^rs_jp\(1),
      I5 => \SUM[3]_INST_0_i_6_n_0\,
      O => OverFlow_mul_INST_0_i_2_n_0
    );
OverFlow_mul_INST_0_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8788"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_6_n_0\,
      I1 => \^rs_jp\(2),
      I2 => \SUM[3]_INST_0_i_1_n_0\,
      I3 => \^rs_jp\(1),
      O => OverFlow_mul_INST_0_i_3_n_0
    );
OverFlow_mul_INST_0_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF55FF44FC44FC"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_1_n_0\,
      I1 => \^rs_jp\(2),
      I2 => \^rs_jp\(1),
      I3 => \SUM[3]_INST_0_i_3_n_0\,
      I4 => \SUM[3]_INST_0_i_6_n_0\,
      I5 => \^rs_jp\(3),
      O => OverFlow_mul_INST_0_i_4_n_0
    );
\RS_Jp[0]_INST_0\: unisim.vcomponents.MUXF7
     port map (
      I0 => \RS_Jp[0]_INST_0_i_1_n_0\,
      I1 => \RS_Jp[0]_INST_0_i_2_n_0\,
      O => \^rs_jp\(0),
      S => RegSel_A(2)
    );
\RS_Jp[0]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(0),
      I1 => R_2(0),
      I2 => RegSel_A(1),
      I3 => R_1(0),
      I4 => RegSel_A(0),
      I5 => R_0(0),
      O => \RS_Jp[0]_INST_0_i_1_n_0\
    );
\RS_Jp[0]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(0),
      I1 => R_6(0),
      I2 => RegSel_A(1),
      I3 => R_5(0),
      I4 => RegSel_A(0),
      I5 => R_4(0),
      O => \RS_Jp[0]_INST_0_i_2_n_0\
    );
\RS_Jp[1]_INST_0\: unisim.vcomponents.MUXF7
     port map (
      I0 => \RS_Jp[1]_INST_0_i_1_n_0\,
      I1 => \RS_Jp[1]_INST_0_i_2_n_0\,
      O => \^rs_jp\(1),
      S => RegSel_A(2)
    );
\RS_Jp[1]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(1),
      I1 => R_2(1),
      I2 => RegSel_A(1),
      I3 => R_1(1),
      I4 => RegSel_A(0),
      I5 => R_0(1),
      O => \RS_Jp[1]_INST_0_i_1_n_0\
    );
\RS_Jp[1]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(1),
      I1 => R_6(1),
      I2 => RegSel_A(1),
      I3 => R_5(1),
      I4 => RegSel_A(0),
      I5 => R_4(1),
      O => \RS_Jp[1]_INST_0_i_2_n_0\
    );
\RS_Jp[2]_INST_0\: unisim.vcomponents.MUXF7
     port map (
      I0 => \RS_Jp[2]_INST_0_i_1_n_0\,
      I1 => \RS_Jp[2]_INST_0_i_2_n_0\,
      O => \^rs_jp\(2),
      S => RegSel_A(2)
    );
\RS_Jp[2]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(2),
      I1 => R_2(2),
      I2 => RegSel_A(1),
      I3 => R_1(2),
      I4 => RegSel_A(0),
      I5 => R_0(2),
      O => \RS_Jp[2]_INST_0_i_1_n_0\
    );
\RS_Jp[2]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(2),
      I1 => R_6(2),
      I2 => RegSel_A(1),
      I3 => R_5(2),
      I4 => RegSel_A(0),
      I5 => R_4(2),
      O => \RS_Jp[2]_INST_0_i_2_n_0\
    );
\RS_Jp[3]_INST_0\: unisim.vcomponents.MUXF7
     port map (
      I0 => \RS_Jp[3]_INST_0_i_1_n_0\,
      I1 => \RS_Jp[3]_INST_0_i_2_n_0\,
      O => \^rs_jp\(3),
      S => RegSel_A(2)
    );
\RS_Jp[3]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(3),
      I1 => R_2(3),
      I2 => RegSel_A(1),
      I3 => R_1(3),
      I4 => RegSel_A(0),
      I5 => R_0(3),
      O => \RS_Jp[3]_INST_0_i_1_n_0\
    );
\RS_Jp[3]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(3),
      I1 => R_6(3),
      I2 => RegSel_A(1),
      I3 => R_5(3),
      I4 => RegSel_A(0),
      I5 => R_4(3),
      O => \RS_Jp[3]_INST_0_i_2_n_0\
    );
\SUM[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \SUM[0]_INST_0_i_1_n_0\,
      I1 => \^rs_jp\(0),
      O => SUM(0)
    );
\SUM[0]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[0]_INST_0_i_2_n_0\,
      I1 => \SUM[0]_INST_0_i_3_n_0\,
      O => \SUM[0]_INST_0_i_1_n_0\,
      S => RegSel_B(2)
    );
\SUM[0]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(0),
      I1 => R_2(0),
      I2 => RegSel_B(1),
      I3 => R_1(0),
      I4 => RegSel_B(0),
      I5 => R_0(0),
      O => \SUM[0]_INST_0_i_2_n_0\
    );
\SUM[0]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(0),
      I1 => R_6(0),
      I2 => RegSel_B(1),
      I3 => R_5(0),
      I4 => RegSel_B(0),
      I5 => R_4(0),
      O => \SUM[0]_INST_0_i_3_n_0\
    );
\SUM[1]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \SUM[1]_INST_0_i_1_n_0\,
      O => SUM(1)
    );
\SUM[1]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D2782D87"
    )
        port map (
      I0 => \^rs_jp\(0),
      I1 => \SUM[0]_INST_0_i_1_n_0\,
      I2 => \SUM[3]_INST_0_i_6_n_0\,
      I3 => C_in,
      I4 => \^rs_jp\(1),
      O => \SUM[1]_INST_0_i_1_n_0\
    );
\SUM[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_2_n_0\,
      I1 => C_in,
      I2 => \^rs_jp\(2),
      I3 => \SUM[3]_INST_0_i_1_n_0\,
      O => SUM(2)
    );
\SUM[3]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"718E2BD48E71D42B"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_1_n_0\,
      I1 => \^rs_jp\(2),
      I2 => \SUM[3]_INST_0_i_2_n_0\,
      I3 => \SUM[3]_INST_0_i_3_n_0\,
      I4 => C_in,
      I5 => \^rs_jp\(3),
      O => SUM(3)
    );
\SUM[3]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[3]_INST_0_i_4_n_0\,
      I1 => \SUM[3]_INST_0_i_5_n_0\,
      O => \SUM[3]_INST_0_i_1_n_0\,
      S => RegSel_B(2)
    );
\SUM[3]_INST_0_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(1),
      I1 => R_6(1),
      I2 => RegSel_B(1),
      I3 => R_5(1),
      I4 => RegSel_B(0),
      I5 => R_4(1),
      O => \SUM[3]_INST_0_i_10_n_0\
    );
\SUM[3]_INST_0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFF808B0"
    )
        port map (
      I0 => \SUM[0]_INST_0_i_1_n_0\,
      I1 => \^rs_jp\(0),
      I2 => C_in,
      I3 => \^rs_jp\(1),
      I4 => \SUM[3]_INST_0_i_6_n_0\,
      O => \SUM[3]_INST_0_i_2_n_0\
    );
\SUM[3]_INST_0_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[3]_INST_0_i_7_n_0\,
      I1 => \SUM[3]_INST_0_i_8_n_0\,
      O => \SUM[3]_INST_0_i_3_n_0\,
      S => RegSel_B(2)
    );
\SUM[3]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"505F3030505F3F3F"
    )
        port map (
      I0 => R_3(2),
      I1 => R_2(2),
      I2 => RegSel_B(1),
      I3 => R_1(2),
      I4 => RegSel_B(0),
      I5 => R_0(2),
      O => \SUM[3]_INST_0_i_4_n_0\
    );
\SUM[3]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"505F3030505F3F3F"
    )
        port map (
      I0 => R_7(2),
      I1 => R_6(2),
      I2 => RegSel_B(1),
      I3 => R_5(2),
      I4 => RegSel_B(0),
      I5 => R_4(2),
      O => \SUM[3]_INST_0_i_5_n_0\
    );
\SUM[3]_INST_0_i_6\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[3]_INST_0_i_9_n_0\,
      I1 => \SUM[3]_INST_0_i_10_n_0\,
      O => \SUM[3]_INST_0_i_6_n_0\,
      S => RegSel_B(2)
    );
\SUM[3]_INST_0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"505F3030505F3F3F"
    )
        port map (
      I0 => R_3(3),
      I1 => R_2(3),
      I2 => RegSel_B(1),
      I3 => R_1(3),
      I4 => RegSel_B(0),
      I5 => R_0(3),
      O => \SUM[3]_INST_0_i_7_n_0\
    );
\SUM[3]_INST_0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"505F3030505F3F3F"
    )
        port map (
      I0 => R_7(3),
      I1 => R_6(3),
      I2 => RegSel_B(1),
      I3 => R_5(3),
      I4 => RegSel_B(0),
      I5 => R_4(3),
      O => \SUM[3]_INST_0_i_8_n_0\
    );
\SUM[3]_INST_0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(1),
      I1 => R_2(1),
      I2 => RegSel_B(1),
      I3 => R_1(1),
      I4 => RegSel_B(0),
      I5 => R_0(1),
      O => \SUM[3]_INST_0_i_9_n_0\
    );
Zero_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008800080000080"
    )
        port map (
      I0 => \SUM[1]_INST_0_i_1_n_0\,
      I1 => Zero_INST_0_i_1_n_0,
      I2 => Zero_INST_0_i_2_n_0,
      I3 => \SUM[3]_INST_0_i_2_n_0\,
      I4 => Zero_INST_0_i_3_n_0,
      I5 => \SUM[3]_INST_0_i_1_n_0\,
      O => Zero
    );
Zero_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^rs_jp\(0),
      I1 => \SUM[0]_INST_0_i_1_n_0\,
      O => Zero_INST_0_i_1_n_0
    );
Zero_INST_0_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \^rs_jp\(3),
      I1 => C_in,
      I2 => \SUM[3]_INST_0_i_3_n_0\,
      O => Zero_INST_0_i_2_n_0
    );
Zero_INST_0_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => C_in,
      I1 => \^rs_jp\(2),
      O => Zero_INST_0_i_3_n_0
    );
Zero_mul_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0096000000000069"
    )
        port map (
      I0 => OverFlow_mul_INST_0_i_3_n_0,
      I1 => OverFlow_mul_INST_0_i_2_n_0,
      I2 => Zero_mul_INST_0_i_1_n_0,
      I3 => Zero_mul_INST_0_i_2_n_0,
      I4 => Zero_mul_INST_0_i_3_n_0,
      I5 => OverFlow_mul_INST_0_i_1_n_0,
      O => Zero_mul
    );
Zero_mul_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_3_n_0\,
      I1 => \^rs_jp\(0),
      O => Zero_mul_INST_0_i_1_n_0
    );
Zero_mul_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ECE0"
    )
        port map (
      I0 => \^rs_jp\(1),
      I1 => \^rs_jp\(0),
      I2 => \SUM[0]_INST_0_i_1_n_0\,
      I3 => \SUM[3]_INST_0_i_6_n_0\,
      O => Zero_mul_INST_0_i_2_n_0
    );
Zero_mul_INST_0_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \SUM[3]_INST_0_i_1_n_0\,
      I1 => \^rs_jp\(0),
      O => Zero_mul_INST_0_i_3_n_0
    );
end STRUCTURE;
