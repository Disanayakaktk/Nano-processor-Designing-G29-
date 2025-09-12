-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Sat May 17 23:26:49 2025
-- Host        : DESKTOP-KNQFSEA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ ALU_2Mux_0_sim_netlist.vhdl
-- Design      : ALU_2Mux_0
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
    OverFlow : out STD_LOGIC;
    Zero : out STD_LOGIC;
    RS_Jp : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "ALU_2Mux_0,ALU_2Mux,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "ALU_2Mux,Vivado 2018.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal OverFlow_INST_0_i_2_n_0 : STD_LOGIC;
  signal OverFlow_INST_0_i_3_n_0 : STD_LOGIC;
  signal \^rs_jp\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \RS_Jp[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[1]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \RS_Jp[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \RS_Jp[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \^sum\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \SUM[1]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \SUM[1]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \SUM[1]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \SUM[1]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \SUM[3]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \U0/MuxB_Out\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \U0/RCA_4_0/A2_out\ : STD_LOGIC;
  signal \U0/RCA_4_0/FA1_C\ : STD_LOGIC;
  signal \U0/RCA_4_0/FA3/HA0_S\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \SUM[3]_INST_0_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \SUM[3]_INST_0_i_4\ : label is "soft_lutpair0";
begin
  RS_Jp(3 downto 0) <= \^rs_jp\(3 downto 0);
  SUM(3 downto 0) <= \^sum\(3 downto 0);
OverFlow_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF6F66666606000"
    )
        port map (
      I0 => C_in,
      I1 => \^rs_jp\(3),
      I2 => \U0/RCA_4_0/FA1_C\,
      I3 => \U0/MuxB_Out\(2),
      I4 => \U0/RCA_4_0/A2_out\,
      I5 => \U0/MuxB_Out\(3),
      O => OverFlow
    );
OverFlow_INST_0_i_1: unisim.vcomponents.MUXF7
     port map (
      I0 => OverFlow_INST_0_i_2_n_0,
      I1 => OverFlow_INST_0_i_3_n_0,
      O => \U0/MuxB_Out\(3),
      S => RegSel_B(2)
    );
OverFlow_INST_0_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(3),
      I1 => R_2(3),
      I2 => RegSel_B(1),
      I3 => R_1(3),
      I4 => RegSel_B(0),
      I5 => R_0(3),
      O => OverFlow_INST_0_i_2_n_0
    );
OverFlow_INST_0_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(3),
      I1 => R_6(3),
      I2 => RegSel_B(1),
      I3 => R_5(3),
      I4 => RegSel_B(0),
      I5 => R_4(3),
      O => OverFlow_INST_0_i_3_n_0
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
      I0 => \^rs_jp\(0),
      I1 => \U0/MuxB_Out\(0),
      O => \^sum\(0)
    );
\SUM[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28D7D728"
    )
        port map (
      I0 => \^rs_jp\(0),
      I1 => \U0/MuxB_Out\(0),
      I2 => C_in,
      I3 => \^rs_jp\(1),
      I4 => \U0/MuxB_Out\(1),
      O => \^sum\(1)
    );
\SUM[1]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[1]_INST_0_i_3_n_0\,
      I1 => \SUM[1]_INST_0_i_4_n_0\,
      O => \U0/MuxB_Out\(0),
      S => RegSel_B(2)
    );
\SUM[1]_INST_0_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[1]_INST_0_i_5_n_0\,
      I1 => \SUM[1]_INST_0_i_6_n_0\,
      O => \U0/MuxB_Out\(1),
      S => RegSel_B(2)
    );
\SUM[1]_INST_0_i_3\: unisim.vcomponents.LUT6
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
      O => \SUM[1]_INST_0_i_3_n_0\
    );
\SUM[1]_INST_0_i_4\: unisim.vcomponents.LUT6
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
      O => \SUM[1]_INST_0_i_4_n_0\
    );
\SUM[1]_INST_0_i_5\: unisim.vcomponents.LUT6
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
      O => \SUM[1]_INST_0_i_5_n_0\
    );
\SUM[1]_INST_0_i_6\: unisim.vcomponents.LUT6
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
      O => \SUM[1]_INST_0_i_6_n_0\
    );
\SUM[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \U0/MuxB_Out\(2),
      I1 => \^rs_jp\(2),
      I2 => C_in,
      I3 => \U0/RCA_4_0/FA1_C\,
      O => \^sum\(2)
    );
\SUM[3]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"17E8"
    )
        port map (
      I0 => \U0/RCA_4_0/A2_out\,
      I1 => \U0/MuxB_Out\(2),
      I2 => \U0/RCA_4_0/FA1_C\,
      I3 => \U0/RCA_4_0/FA3/HA0_S\,
      O => \^sum\(3)
    );
\SUM[3]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => C_in,
      I1 => \^rs_jp\(2),
      O => \U0/RCA_4_0/A2_out\
    );
\SUM[3]_INST_0_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \SUM[3]_INST_0_i_5_n_0\,
      I1 => \SUM[3]_INST_0_i_6_n_0\,
      O => \U0/MuxB_Out\(2),
      S => RegSel_B(2)
    );
\SUM[3]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B0F8FB80"
    )
        port map (
      I0 => \U0/MuxB_Out\(0),
      I1 => \^rs_jp\(0),
      I2 => \U0/MuxB_Out\(1),
      I3 => C_in,
      I4 => \^rs_jp\(1),
      O => \U0/RCA_4_0/FA1_C\
    );
\SUM[3]_INST_0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \U0/MuxB_Out\(3),
      I1 => \^rs_jp\(3),
      I2 => C_in,
      O => \U0/RCA_4_0/FA3/HA0_S\
    );
\SUM[3]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_3(2),
      I1 => R_2(2),
      I2 => RegSel_B(1),
      I3 => R_1(2),
      I4 => RegSel_B(0),
      I5 => R_0(2),
      O => \SUM[3]_INST_0_i_5_n_0\
    );
\SUM[3]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => R_7(2),
      I1 => R_6(2),
      I2 => RegSel_B(1),
      I3 => R_5(2),
      I4 => RegSel_B(0),
      I5 => R_4(2),
      O => \SUM[3]_INST_0_i_6_n_0\
    );
Zero_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002020002000001"
    )
        port map (
      I0 => \U0/RCA_4_0/FA3/HA0_S\,
      I1 => \^sum\(0),
      I2 => \^sum\(1),
      I3 => \U0/RCA_4_0/FA1_C\,
      I4 => \U0/RCA_4_0/A2_out\,
      I5 => \U0/MuxB_Out\(2),
      O => Zero
    );
end STRUCTURE;
