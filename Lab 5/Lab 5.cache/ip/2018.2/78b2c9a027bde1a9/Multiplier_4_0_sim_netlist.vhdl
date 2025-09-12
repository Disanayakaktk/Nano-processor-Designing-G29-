-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Sat May 24 11:17:35 2025
-- Host        : DESKTOP-KNQFSEA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ Multiplier_4_0_sim_netlist.vhdl
-- Design      : Multiplier_4_0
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
    A : in STD_LOGIC_VECTOR ( 3 downto 0 );
    B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Y : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "Multiplier_4_0,Multiplier_4,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "Multiplier_4,Vivado 2018.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \Y[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \Y[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \Y[3]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \Y[3]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \Y[3]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \Y[3]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \Y[4]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \Y[5]_INST_0_i_6_n_0\ : STD_LOGIC;
begin
\Y[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A(0),
      I1 => B(0),
      O => Y(0)
    );
\Y[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7888"
    )
        port map (
      I0 => A(1),
      I1 => B(0),
      I2 => A(0),
      I3 => B(1),
      O => Y(1)
    );
\Y[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6F5F6CA06CA06CA0"
    )
        port map (
      I0 => B(2),
      I1 => A(2),
      I2 => A(0),
      I3 => B(0),
      I4 => A(1),
      I5 => B(1),
      O => Y(2)
    );
\Y[3]_INST_0\: unisim.vcomponents.MUXF8
     port map (
      I0 => \Y[3]_INST_0_i_1_n_0\,
      I1 => \Y[3]_INST_0_i_2_n_0\,
      O => Y(3),
      S => B(2)
    );
\Y[3]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[3]_INST_0_i_3_n_0\,
      I1 => \Y[3]_INST_0_i_4_n_0\,
      O => \Y[3]_INST_0_i_1_n_0\,
      S => A(2)
    );
\Y[3]_INST_0_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[3]_INST_0_i_5_n_0\,
      I1 => \Y[3]_INST_0_i_6_n_0\,
      O => \Y[3]_INST_0_i_2_n_0\,
      S => A(2)
    );
\Y[3]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"15FFAA00EA00AA00"
    )
        port map (
      I0 => A(3),
      I1 => A(1),
      I2 => B(1),
      I3 => B(0),
      I4 => A(0),
      I5 => B(3),
      O => \Y[3]_INST_0_i_3_n_0\
    );
\Y[3]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"403FBFC03FC03FC0"
    )
        port map (
      I0 => A(1),
      I1 => B(0),
      I2 => A(3),
      I3 => B(1),
      I4 => B(3),
      I5 => A(0),
      O => \Y[3]_INST_0_i_4_n_0\
    );
\Y[3]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F877077777888888"
    )
        port map (
      I0 => B(0),
      I1 => A(3),
      I2 => B(1),
      I3 => A(0),
      I4 => B(3),
      I5 => A(1),
      O => \Y[3]_INST_0_i_5_n_0\
    );
\Y[3]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BC8743870378FC78"
    )
        port map (
      I0 => A(3),
      I1 => B(0),
      I2 => B(1),
      I3 => A(0),
      I4 => B(3),
      I5 => A(1),
      O => \Y[3]_INST_0_i_6_n_0\
    );
\Y[4]_INST_0\: unisim.vcomponents.MUXF8
     port map (
      I0 => \Y[4]_INST_0_i_1_n_0\,
      I1 => \Y[4]_INST_0_i_2_n_0\,
      O => Y(4),
      S => B(2)
    );
\Y[4]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[4]_INST_0_i_3_n_0\,
      I1 => \Y[4]_INST_0_i_4_n_0\,
      O => \Y[4]_INST_0_i_1_n_0\,
      S => A(2)
    );
\Y[4]_INST_0_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[4]_INST_0_i_5_n_0\,
      I1 => \Y[4]_INST_0_i_6_n_0\,
      O => \Y[4]_INST_0_i_2_n_0\,
      S => A(2)
    );
\Y[4]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFF000F800F000"
    )
        port map (
      I0 => A(0),
      I1 => B(0),
      I2 => B(1),
      I3 => A(3),
      I4 => B(3),
      I5 => A(1),
      O => \Y[4]_INST_0_i_3_n_0\
    );
\Y[4]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFF440074804400"
    )
        port map (
      I0 => B(0),
      I1 => A(3),
      I2 => A(0),
      I3 => B(1),
      I4 => B(3),
      I5 => A(1),
      O => \Y[4]_INST_0_i_4_n_0\
    );
\Y[4]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C07FC8C0F8C8C0C0"
    )
        port map (
      I0 => B(0),
      I1 => A(3),
      I2 => B(1),
      I3 => A(0),
      I4 => A(1),
      I5 => B(3),
      O => \Y[4]_INST_0_i_5_n_0\
    );
\Y[4]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9F0320DF03DF87DF"
    )
        port map (
      I0 => A(3),
      I1 => B(0),
      I2 => B(1),
      I3 => A(1),
      I4 => A(0),
      I5 => B(3),
      O => \Y[4]_INST_0_i_6_n_0\
    );
\Y[5]_INST_0\: unisim.vcomponents.MUXF8
     port map (
      I0 => \Y[5]_INST_0_i_1_n_0\,
      I1 => \Y[5]_INST_0_i_2_n_0\,
      O => Y(5),
      S => B(2)
    );
\Y[5]_INST_0_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[5]_INST_0_i_3_n_0\,
      I1 => \Y[5]_INST_0_i_4_n_0\,
      O => \Y[5]_INST_0_i_1_n_0\,
      S => A(2)
    );
\Y[5]_INST_0_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \Y[5]_INST_0_i_5_n_0\,
      I1 => \Y[5]_INST_0_i_6_n_0\,
      O => \Y[5]_INST_0_i_2_n_0\,
      S => A(2)
    );
\Y[5]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => B(0),
      I1 => B(3),
      I2 => A(1),
      I3 => A(0),
      I4 => B(1),
      I5 => A(3),
      O => \Y[5]_INST_0_i_3_n_0\
    );
\Y[5]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"15FFFFFFAA000000"
    )
        port map (
      I0 => B(0),
      I1 => A(1),
      I2 => A(0),
      I3 => B(1),
      I4 => A(3),
      I5 => B(3),
      O => \Y[5]_INST_0_i_4_n_0\
    );
\Y[5]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F70F0F0F0F0F0F0"
    )
        port map (
      I0 => B(1),
      I1 => B(0),
      I2 => A(3),
      I3 => A(0),
      I4 => A(1),
      I5 => B(3),
      O => \Y[5]_INST_0_i_5_n_0\
    );
\Y[5]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAA5562AF9500AA"
    )
        port map (
      I0 => A(3),
      I1 => B(0),
      I2 => A(0),
      I3 => B(1),
      I4 => B(3),
      I5 => A(1),
      O => \Y[5]_INST_0_i_6_n_0\
    );
\Y[6]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7000"
    )
        port map (
      I0 => A(2),
      I1 => B(2),
      I2 => B(3),
      I3 => A(3),
      O => Y(6)
    );
\Y[7]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => A(2),
      I1 => B(3),
      I2 => A(3),
      I3 => B(2),
      O => Y(7)
    );
end STRUCTURE;
