-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 14:10:47 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_Instruction_decorder_0_0/design_1_Instruction_decorder_0_0_sim_netlist.vhdl
-- Design      : design_1_Instruction_decorder_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Instruction_decorder_0_0 is
  port (
    Reg_read_EN : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Lord_sel : out STD_LOGIC_VECTOR ( 1 downto 0 );
    Imid_val : out STD_LOGIC_VECTOR ( 3 downto 0 );
    RegA_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    RegB_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    AddSub_Sel : out STD_LOGIC;
    Comp_Sel : out STD_LOGIC;
    Reg_Master_Read_En : out STD_LOGIC;
    ChekZero : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Insruction : in STD_LOGIC_VECTOR ( 12 downto 0 );
    JumpFlag : out STD_LOGIC;
    JumpAddres : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_Instruction_decorder_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Instruction_decorder_0_0 : entity is "design_1_Instruction_decorder_0_0,Instruction_decorder,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_Instruction_decorder_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_Instruction_decorder_0_0 : entity is "Instruction_decorder,Vivado 2018.1";
end design_1_Instruction_decorder_0_0;

architecture STRUCTURE of design_1_Instruction_decorder_0_0 is
  signal \^insruction\ : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal JumpFlag_INST_0_i_1_n_0 : STD_LOGIC;
begin
  AddSub_Sel <= \^insruction\(10);
  Imid_val(3 downto 0) <= \^insruction\(3 downto 0);
  JumpAddres(2 downto 0) <= \^insruction\(2 downto 0);
  Lord_sel(1 downto 0) <= \^insruction\(12 downto 11);
  RegB_Sel(2 downto 0) <= \^insruction\(6 downto 4);
  Reg_read_EN(2 downto 0) <= \^insruction\(9 downto 7);
  \^insruction\(12 downto 0) <= Insruction(12 downto 0);
Comp_Sel_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^insruction\(11),
      I1 => \^insruction\(10),
      I2 => \^insruction\(12),
      O => Comp_Sel
    );
JumpFlag_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => ChekZero(1),
      I1 => \^insruction\(12),
      I2 => \^insruction\(10),
      I3 => JumpFlag_INST_0_i_1_n_0,
      O => JumpFlag
    );
JumpFlag_INST_0_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEFF"
    )
        port map (
      I0 => ChekZero(3),
      I1 => ChekZero(0),
      I2 => ChekZero(2),
      I3 => \^insruction\(11),
      O => JumpFlag_INST_0_i_1_n_0
    );
\RegA_Sel[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A8AA"
    )
        port map (
      I0 => \^insruction\(7),
      I1 => \^insruction\(11),
      I2 => \^insruction\(10),
      I3 => \^insruction\(12),
      O => RegA_Sel(0)
    );
\RegA_Sel[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A8AA"
    )
        port map (
      I0 => \^insruction\(8),
      I1 => \^insruction\(11),
      I2 => \^insruction\(10),
      I3 => \^insruction\(12),
      O => RegA_Sel(1)
    );
\RegA_Sel[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A8AA"
    )
        port map (
      I0 => \^insruction\(9),
      I1 => \^insruction\(11),
      I2 => \^insruction\(10),
      I3 => \^insruction\(12),
      O => RegA_Sel(2)
    );
Reg_Master_Read_En_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^insruction\(10),
      I1 => \^insruction\(11),
      O => Reg_Master_Read_En
    );
end STRUCTURE;
