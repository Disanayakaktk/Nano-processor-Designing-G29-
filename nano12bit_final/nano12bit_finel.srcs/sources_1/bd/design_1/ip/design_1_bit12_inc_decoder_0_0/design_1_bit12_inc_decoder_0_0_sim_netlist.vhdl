-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Sun May 18 11:25:45 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_bit12_inc_decoder_0_0/design_1_bit12_inc_decoder_0_0_sim_netlist.vhdl
-- Design      : design_1_bit12_inc_decoder_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_bit12_inc_decoder_0_0_bit12_inc_decoder is
  port (
    JumpFlag : out STD_LOGIC;
    ChekZero : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Insruction : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_bit12_inc_decoder_0_0_bit12_inc_decoder : entity is "bit12_inc_decoder";
end design_1_bit12_inc_decoder_0_0_bit12_inc_decoder;

architecture STRUCTURE of design_1_bit12_inc_decoder_0_0_bit12_inc_decoder is
begin
\/i_\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => ChekZero(0),
      I1 => ChekZero(1),
      I2 => Insruction(0),
      I3 => Insruction(1),
      I4 => ChekZero(3),
      I5 => ChekZero(2),
      O => JumpFlag
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_bit12_inc_decoder_0_0 is
  port (
    Reg_read_EN : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Lord_sel : out STD_LOGIC;
    Imid_val : out STD_LOGIC_VECTOR ( 3 downto 0 );
    RegA_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    RegB_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    AddSub_Sel : out STD_LOGIC;
    Reg_Master_Read_En : out STD_LOGIC;
    ChekZero : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Insruction : in STD_LOGIC_VECTOR ( 11 downto 0 );
    JumpFlag : out STD_LOGIC;
    JumpAddres : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_bit12_inc_decoder_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_bit12_inc_decoder_0_0 : entity is "design_1_bit12_inc_decoder_0_0,bit12_inc_decoder,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_bit12_inc_decoder_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_bit12_inc_decoder_0_0 : entity is "bit12_inc_decoder,Vivado 2018.1";
end design_1_bit12_inc_decoder_0_0;

architecture STRUCTURE of design_1_bit12_inc_decoder_0_0 is
  signal \^insruction\ : STD_LOGIC_VECTOR ( 11 downto 0 );
begin
  AddSub_Sel <= \^insruction\(10);
  Imid_val(3 downto 0) <= \^insruction\(3 downto 0);
  JumpAddres(2 downto 0) <= \^insruction\(2 downto 0);
  Lord_sel <= \^insruction\(11);
  RegA_Sel(2 downto 0) <= \^insruction\(9 downto 7);
  RegB_Sel(2 downto 0) <= \^insruction\(6 downto 4);
  Reg_read_EN(2 downto 0) <= \^insruction\(9 downto 7);
  \^insruction\(11 downto 0) <= Insruction(11 downto 0);
Reg_Master_Read_En_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^insruction\(10),
      I1 => \^insruction\(11),
      O => Reg_Master_Read_En
    );
U0: entity work.design_1_bit12_inc_decoder_0_0_bit12_inc_decoder
     port map (
      ChekZero(3 downto 0) => ChekZero(3 downto 0),
      Insruction(1 downto 0) => \^insruction\(11 downto 10),
      JumpFlag => JumpFlag
    );
end STRUCTURE;
