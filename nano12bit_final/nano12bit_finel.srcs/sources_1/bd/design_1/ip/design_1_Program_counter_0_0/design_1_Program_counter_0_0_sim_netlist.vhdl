-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Sun May 18 11:25:45 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_Program_counter_0_0/design_1_Program_counter_0_0_sim_netlist.vhdl
-- Design      : design_1_Program_counter_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0_D_FF is
  port (
    \Instruction_addres[0]\ : out STD_LOGIC;
    Clk : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 0 to 0 );
    Reset : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Program_counter_0_0_D_FF : entity is "D_FF";
end design_1_Program_counter_0_0_D_FF;

architecture STRUCTURE of design_1_Program_counter_0_0_D_FF is
  signal \^instruction_addres[0]\ : STD_LOGIC;
  signal Q_i_1_n_0 : STD_LOGIC;
begin
  \Instruction_addres[0]\ <= \^instruction_addres[0]\;
Q_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00D1"
    )
        port map (
      I0 => \^instruction_addres[0]\,
      I1 => jump_flag,
      I2 => jump_address(0),
      I3 => Reset,
      O => Q_i_1_n_0
    );
Q_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => Q_i_1_n_0,
      Q => \^instruction_addres[0]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0_D_FF_0 is
  port (
    Instruction_addres : out STD_LOGIC_VECTOR ( 0 to 0 );
    Clk : in STD_LOGIC;
    Q_reg_0 : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 0 to 0 );
    Reset : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Program_counter_0_0_D_FF_0 : entity is "D_FF";
end design_1_Program_counter_0_0_D_FF_0;

architecture STRUCTURE of design_1_Program_counter_0_0_D_FF_0 is
  signal \^instruction_addres\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \Q_i_1__0_n_0\ : STD_LOGIC;
begin
  Instruction_addres(0) <= \^instruction_addres\(0);
\Q_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000F606"
    )
        port map (
      I0 => \^instruction_addres\(0),
      I1 => Q_reg_0,
      I2 => jump_flag,
      I3 => jump_address(0),
      I4 => Reset,
      O => \Q_i_1__0_n_0\
    );
Q_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \Q_i_1__0_n_0\,
      Q => \^instruction_addres\(0),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0_D_FF_1 is
  port (
    Instruction_addres : out STD_LOGIC_VECTOR ( 0 to 0 );
    Clk : in STD_LOGIC;
    Q_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q_reg_1 : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 0 to 0 );
    Reset : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Program_counter_0_0_D_FF_1 : entity is "D_FF";
end design_1_Program_counter_0_0_D_FF_1;

architecture STRUCTURE of design_1_Program_counter_0_0_D_FF_1 is
  signal \^instruction_addres\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \Q_i_1__1_n_0\ : STD_LOGIC;
begin
  Instruction_addres(0) <= \^instruction_addres\(0);
\Q_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF6A006A"
    )
        port map (
      I0 => \^instruction_addres\(0),
      I1 => Q_reg_0(0),
      I2 => Q_reg_1,
      I3 => jump_flag,
      I4 => jump_address(0),
      I5 => Reset,
      O => \Q_i_1__1_n_0\
    );
Q_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \Q_i_1__1_n_0\,
      Q => \^instruction_addres\(0),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0_Program_counter is
  port (
    Instruction_addres_0_sp_1 : out STD_LOGIC;
    Instruction_addres : out STD_LOGIC_VECTOR ( 1 downto 0 );
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Reset : in STD_LOGIC;
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Program_counter_0_0_Program_counter : entity is "Program_counter";
end design_1_Program_counter_0_0_Program_counter;

architecture STRUCTURE of design_1_Program_counter_0_0_Program_counter is
  signal \^instruction_addres\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal Instruction_addres_0_sn_1 : STD_LOGIC;
begin
  Instruction_addres(1 downto 0) <= \^instruction_addres\(1 downto 0);
  Instruction_addres_0_sp_1 <= Instruction_addres_0_sn_1;
DFF_bit0: entity work.design_1_Program_counter_0_0_D_FF
     port map (
      Clk => Clk,
      \Instruction_addres[0]\ => Instruction_addres_0_sn_1,
      Reset => Reset,
      jump_address(0) => jump_address(0),
      jump_flag => jump_flag
    );
DFF_bit1: entity work.design_1_Program_counter_0_0_D_FF_0
     port map (
      Clk => Clk,
      Instruction_addres(0) => \^instruction_addres\(0),
      Q_reg_0 => Instruction_addres_0_sn_1,
      Reset => Reset,
      jump_address(0) => jump_address(1),
      jump_flag => jump_flag
    );
DFF_bit2: entity work.design_1_Program_counter_0_0_D_FF_1
     port map (
      Clk => Clk,
      Instruction_addres(0) => \^instruction_addres\(1),
      Q_reg_0(0) => \^instruction_addres\(0),
      Q_reg_1 => Instruction_addres_0_sn_1,
      Reset => Reset,
      jump_address(0) => jump_address(2),
      jump_flag => jump_flag
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0_MY_ONE is
  port (
    Instruction_addres_0_sp_1 : out STD_LOGIC;
    Instruction_addres : out STD_LOGIC_VECTOR ( 1 downto 0 );
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Reset : in STD_LOGIC;
    Clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_Program_counter_0_0_MY_ONE : entity is "MY_ONE";
end design_1_Program_counter_0_0_MY_ONE;

architecture STRUCTURE of design_1_Program_counter_0_0_MY_ONE is
  signal Instruction_addres_0_sn_1 : STD_LOGIC;
begin
  Instruction_addres_0_sp_1 <= Instruction_addres_0_sn_1;
PC: entity work.design_1_Program_counter_0_0_Program_counter
     port map (
      Clk => Clk,
      Instruction_addres(1 downto 0) => Instruction_addres(1 downto 0),
      Instruction_addres_0_sp_1 => Instruction_addres_0_sn_1,
      Reset => Reset,
      jump_address(2 downto 0) => jump_address(2 downto 0),
      jump_flag => jump_flag
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_Program_counter_0_0 is
  port (
    Instruction_addres : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Reset : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_Program_counter_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_Program_counter_0_0 : entity is "design_1_Program_counter_0_0,MY_ONE,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_Program_counter_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_Program_counter_0_0 : entity is "MY_ONE,Vivado 2018.1";
end design_1_Program_counter_0_0;

architecture STRUCTURE of design_1_Program_counter_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of Clk : signal is "XIL_INTERFACENAME Clk, ASSOCIATED_RESET Reset, FREQ_HZ 100000000, PHASE 0.000";
  attribute x_interface_info of Reset : signal is "xilinx.com:signal:reset:1.0 Reset RST";
  attribute x_interface_parameter of Reset : signal is "XIL_INTERFACENAME Reset, POLARITY ACTIVE_LOW";
begin
U0: entity work.design_1_Program_counter_0_0_MY_ONE
     port map (
      Clk => Clk,
      Instruction_addres(1 downto 0) => Instruction_addres(2 downto 1),
      Instruction_addres_0_sp_1 => Instruction_addres(0),
      Reset => Reset,
      jump_address(2 downto 0) => jump_address(2 downto 0),
      jump_flag => jump_flag
    );
end STRUCTURE;
