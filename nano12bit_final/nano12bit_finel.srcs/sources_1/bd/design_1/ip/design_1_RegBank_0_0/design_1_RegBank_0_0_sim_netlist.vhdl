-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Sun May 18 11:27:03 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_RegBank_0_0/design_1_RegBank_0_0_sim_netlist.vhdl
-- Design      : design_1_RegBank_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Decoder_2_to_4 is
  port (
    regsel_signal : out STD_LOGIC_VECTOR ( 2 downto 0 );
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    En : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Decoder_2_to_4 : entity is "Decoder_2_to_4";
end design_1_RegBank_0_0_Decoder_2_to_4;

architecture STRUCTURE of design_1_RegBank_0_0_Decoder_2_to_4 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Q[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \Q[3]_i_1__0\ : label is "soft_lutpair0";
begin
\Q[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => RegSel(0),
      I1 => En,
      I2 => RegSel(2),
      I3 => RegSel(1),
      O => regsel_signal(1)
    );
\Q[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => RegSel(0),
      I1 => En,
      I2 => RegSel(2),
      I3 => RegSel(1),
      O => regsel_signal(0)
    );
\Q[3]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => RegSel(0),
      I1 => En,
      I2 => RegSel(2),
      I3 => RegSel(1),
      O => regsel_signal(2)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Decoder_2_to_4_6 is
  port (
    regsel_signal : out STD_LOGIC_VECTOR ( 3 downto 0 );
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    En : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Decoder_2_to_4_6 : entity is "Decoder_2_to_4";
end design_1_RegBank_0_0_Decoder_2_to_4_6;

architecture STRUCTURE of design_1_RegBank_0_0_Decoder_2_to_4_6 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Q[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \Q[3]_i_1__0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \Q[3]_i_1__1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \Q[3]_i_1__2\ : label is "soft_lutpair2";
begin
\Q[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => RegSel(0),
      I1 => RegSel(2),
      I2 => En,
      I3 => RegSel(1),
      O => regsel_signal(0)
    );
\Q[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => RegSel(0),
      I1 => RegSel(2),
      I2 => En,
      I3 => RegSel(1),
      O => regsel_signal(2)
    );
\Q[3]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => RegSel(0),
      I1 => RegSel(2),
      I2 => En,
      I3 => RegSel(1),
      O => regsel_signal(1)
    );
\Q[3]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => RegSel(0),
      I1 => RegSel(2),
      I2 => En,
      I3 => RegSel(1),
      O => regsel_signal(3)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg is
  port (
    Data_Bus_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg : entity is "Reg";
end design_1_RegBank_0_0_Reg;

architecture STRUCTURE of design_1_RegBank_0_0_Reg is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_1(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_1(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_1(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_1(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_0 is
  port (
    Data_Bus_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_0 : entity is "Reg";
end design_1_RegBank_0_0_Reg_0;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_0 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_2(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_2(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_2(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_2(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_1 is
  port (
    Data_Bus_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_1 : entity is "Reg";
end design_1_RegBank_0_0_Reg_1;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_1 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_3(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_3(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_3(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_3(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_2 is
  port (
    Data_Bus_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_2 : entity is "Reg";
end design_1_RegBank_0_0_Reg_2;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_2 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_4(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_4(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_4(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_4(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_3 is
  port (
    Data_Bus_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_3 : entity is "Reg";
end design_1_RegBank_0_0_Reg_3;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_3 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_5(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_5(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_5(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_5(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_4 is
  port (
    Data_Bus_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_4 : entity is "Reg";
end design_1_RegBank_0_0_Reg_4;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_4 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_6(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_6(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_6(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_6(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Reg_5 is
  port (
    Data_Bus_7 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Reg_5 : entity is "Reg";
end design_1_RegBank_0_0_Reg_5;

architecture STRUCTURE of design_1_RegBank_0_0_Reg_5 is
begin
\Q_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(0),
      Q => Data_Bus_7(0),
      R => Reset
    );
\Q_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(1),
      Q => Data_Bus_7(1),
      R => Reset
    );
\Q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(2),
      Q => Data_Bus_7(2),
      R => Reset
    );
\Q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => E(0),
      D => Data_IN(3),
      Q => Data_Bus_7(3),
      R => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_Decoder_3_to_8 is
  port (
    regsel_signal : out STD_LOGIC_VECTOR ( 6 downto 0 );
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    En : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_Decoder_3_to_8 : entity is "Decoder_3_to_8";
end design_1_RegBank_0_0_Decoder_3_to_8;

architecture STRUCTURE of design_1_RegBank_0_0_Decoder_3_to_8 is
begin
Decoder_2_to_4_0: entity work.design_1_RegBank_0_0_Decoder_2_to_4
     port map (
      En => En,
      RegSel(2 downto 0) => RegSel(2 downto 0),
      regsel_signal(2 downto 0) => regsel_signal(2 downto 0)
    );
Decoder_2_to_4_1: entity work.design_1_RegBank_0_0_Decoder_2_to_4_6
     port map (
      En => En,
      RegSel(2 downto 0) => RegSel(2 downto 0),
      regsel_signal(3 downto 0) => regsel_signal(6 downto 3)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0_RegBank is
  port (
    Data_Bus_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_7 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Reset : in STD_LOGIC;
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Clk : in STD_LOGIC;
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    En : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_RegBank_0_0_RegBank : entity is "RegBank";
end design_1_RegBank_0_0_RegBank;

architecture STRUCTURE of design_1_RegBank_0_0_RegBank is
  signal regsel_signal : STD_LOGIC_VECTOR ( 7 downto 1 );
begin
Decoder_3_to_8_0: entity work.design_1_RegBank_0_0_Decoder_3_to_8
     port map (
      En => En,
      RegSel(2 downto 0) => RegSel(2 downto 0),
      regsel_signal(6 downto 0) => regsel_signal(7 downto 1)
    );
Reg_1: entity work.design_1_RegBank_0_0_Reg
     port map (
      Clk => Clk,
      Data_Bus_1(3 downto 0) => Data_Bus_1(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(1),
      Reset => Reset
    );
Reg_2: entity work.design_1_RegBank_0_0_Reg_0
     port map (
      Clk => Clk,
      Data_Bus_2(3 downto 0) => Data_Bus_2(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(2),
      Reset => Reset
    );
Reg_3: entity work.design_1_RegBank_0_0_Reg_1
     port map (
      Clk => Clk,
      Data_Bus_3(3 downto 0) => Data_Bus_3(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(3),
      Reset => Reset
    );
Reg_4: entity work.design_1_RegBank_0_0_Reg_2
     port map (
      Clk => Clk,
      Data_Bus_4(3 downto 0) => Data_Bus_4(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(4),
      Reset => Reset
    );
Reg_5: entity work.design_1_RegBank_0_0_Reg_3
     port map (
      Clk => Clk,
      Data_Bus_5(3 downto 0) => Data_Bus_5(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(5),
      Reset => Reset
    );
Reg_6: entity work.design_1_RegBank_0_0_Reg_4
     port map (
      Clk => Clk,
      Data_Bus_6(3 downto 0) => Data_Bus_6(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(6),
      Reset => Reset
    );
Reg_7: entity work.design_1_RegBank_0_0_Reg_5
     port map (
      Clk => Clk,
      Data_Bus_7(3 downto 0) => Data_Bus_7(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      E(0) => regsel_signal(7),
      Reset => Reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_RegBank_0_0 is
  port (
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC;
    En : in STD_LOGIC;
    Reset : in STD_LOGIC;
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_7 : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_RegBank_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_RegBank_0_0 : entity is "design_1_RegBank_0_0,RegBank,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_RegBank_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_RegBank_0_0 : entity is "RegBank,Vivado 2018.1";
end design_1_RegBank_0_0;

architecture STRUCTURE of design_1_RegBank_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of Clk : signal is "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Reset, FREQ_HZ 100000000, PHASE 0.000";
  attribute x_interface_info of Reset : signal is "xilinx.com:signal:reset:1.0 Reset RST";
  attribute x_interface_parameter of Reset : signal is "XIL_INTERFACENAME Reset, POLARITY ACTIVE_LOW";
begin
  Data_Bus_0(3) <= \<const0>\;
  Data_Bus_0(2) <= \<const0>\;
  Data_Bus_0(1) <= \<const0>\;
  Data_Bus_0(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_RegBank_0_0_RegBank
     port map (
      Clk => Clk,
      Data_Bus_1(3 downto 0) => Data_Bus_1(3 downto 0),
      Data_Bus_2(3 downto 0) => Data_Bus_2(3 downto 0),
      Data_Bus_3(3 downto 0) => Data_Bus_3(3 downto 0),
      Data_Bus_4(3 downto 0) => Data_Bus_4(3 downto 0),
      Data_Bus_5(3 downto 0) => Data_Bus_5(3 downto 0),
      Data_Bus_6(3 downto 0) => Data_Bus_6(3 downto 0),
      Data_Bus_7(3 downto 0) => Data_Bus_7(3 downto 0),
      Data_IN(3 downto 0) => Data_IN(3 downto 0),
      En => En,
      RegSel(2 downto 0) => RegSel(2 downto 0),
      Reset => Reset
    );
end STRUCTURE;
