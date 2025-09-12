-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 14:10:47 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_COMPARITER_0_0/design_1_COMPARITER_0_0_sim_netlist.vhdl
-- Design      : design_1_COMPARITER_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_COMPARITER_0_0 is
  port (
    ALU_ANS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    COM_EN : in STD_LOGIC;
    COM_WORKING : out STD_LOGIC;
    LOGIC : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_COMPARITER_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_COMPARITER_0_0 : entity is "design_1_COMPARITER_0_0,COMPARITER,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_COMPARITER_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_COMPARITER_0_0 : entity is "COMPARITER,Vivado 2018.1";
end design_1_COMPARITER_0_0;

architecture STRUCTURE of design_1_COMPARITER_0_0 is
  signal \^com_en\ : STD_LOGIC;
begin
  COM_WORKING <= \^com_en\;
  \^com_en\ <= COM_EN;
LOGIC_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => ALU_ANS(3),
      I1 => \^com_en\,
      O => LOGIC
    );
end STRUCTURE;
