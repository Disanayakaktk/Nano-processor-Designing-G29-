-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 14:10:47 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_way3_4bit_MUX_0_0/design_1_way3_4bit_MUX_0_0_sim_netlist.vhdl
-- Design      : design_1_way3_4bit_MUX_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_way3_4bit_MUX_0_0_way3_4bit_MUX is
  port (
    Reg_write_data : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Imidiate_wal : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ALU_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Load_sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    MUL_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_way3_4bit_MUX_0_0_way3_4bit_MUX : entity is "way3_4bit_MUX";
end design_1_way3_4bit_MUX_0_0_way3_4bit_MUX;

architecture STRUCTURE of design_1_way3_4bit_MUX_0_0_way3_4bit_MUX is
begin
\Reg_write_data[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCAC0CAC"
    )
        port map (
      I0 => Imidiate_wal(0),
      I1 => ALU_Ans(0),
      I2 => Load_sel(0),
      I3 => Load_sel(1),
      I4 => MUL_Ans(0),
      O => Reg_write_data(0)
    );
\Reg_write_data[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCAC0CAC"
    )
        port map (
      I0 => Imidiate_wal(1),
      I1 => ALU_Ans(1),
      I2 => Load_sel(0),
      I3 => Load_sel(1),
      I4 => MUL_Ans(1),
      O => Reg_write_data(1)
    );
\Reg_write_data[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCAC0CAC"
    )
        port map (
      I0 => Imidiate_wal(2),
      I1 => ALU_Ans(2),
      I2 => Load_sel(0),
      I3 => Load_sel(1),
      I4 => MUL_Ans(2),
      O => Reg_write_data(2)
    );
\Reg_write_data[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCAC0CAC"
    )
        port map (
      I0 => Imidiate_wal(3),
      I1 => ALU_Ans(3),
      I2 => Load_sel(0),
      I3 => Load_sel(1),
      I4 => MUL_Ans(3),
      O => Reg_write_data(3)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_way3_4bit_MUX_0_0 is
  port (
    Imidiate_wal : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ALU_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    MUL_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Load_sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Reg_write_data : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_way3_4bit_MUX_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_way3_4bit_MUX_0_0 : entity is "design_1_way3_4bit_MUX_0_0,way3_4bit_MUX,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_way3_4bit_MUX_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_way3_4bit_MUX_0_0 : entity is "way3_4bit_MUX,Vivado 2018.1";
end design_1_way3_4bit_MUX_0_0;

architecture STRUCTURE of design_1_way3_4bit_MUX_0_0 is
begin
U0: entity work.design_1_way3_4bit_MUX_0_0_way3_4bit_MUX
     port map (
      ALU_Ans(3 downto 0) => ALU_Ans(3 downto 0),
      Imidiate_wal(3 downto 0) => Imidiate_wal(3 downto 0),
      Load_sel(1 downto 0) => Load_sel(1 downto 0),
      MUL_Ans(3 downto 0) => MUL_Ans(3 downto 0),
      Reg_write_data(3 downto 0) => Reg_write_data(3 downto 0)
    );
end STRUCTURE;
