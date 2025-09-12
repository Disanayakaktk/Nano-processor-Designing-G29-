--Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
--Date        : Mon May 26 14:33:25 2025
--Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
--Command     : generate_target design_1_wrapper.bd
--Design      : design_1_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_wrapper is
  port (
    COM_WORKING_0 : out STD_LOGIC;
    Clk_0 : in STD_LOGIC;
    Data_Bus_7_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Insruction_0 : in STD_LOGIC_VECTOR ( 12 downto 0 );
    Instruction_addres_0 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    LOGIC_0 : out STD_LOGIC;
    OVERFLOW_0 : out STD_LOGIC;
    Reset_0 : in STD_LOGIC;
    ZEROO_0 : out STD_LOGIC
  );
end design_1_wrapper;

architecture STRUCTURE of design_1_wrapper is
  component design_1 is
  port (
    Insruction_0 : in STD_LOGIC_VECTOR ( 12 downto 0 );
    Reset_0 : in STD_LOGIC;
    Clk_0 : in STD_LOGIC;
    OVERFLOW_0 : out STD_LOGIC;
    ZEROO_0 : out STD_LOGIC;
    Instruction_addres_0 : out STD_LOGIC_VECTOR ( 2 downto 0 );
    COM_WORKING_0 : out STD_LOGIC;
    LOGIC_0 : out STD_LOGIC;
    Data_Bus_7_0 : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component design_1;
begin
design_1_i: component design_1
     port map (
      COM_WORKING_0 => COM_WORKING_0,
      Clk_0 => Clk_0,
      Data_Bus_7_0(3 downto 0) => Data_Bus_7_0(3 downto 0),
      Insruction_0(12 downto 0) => Insruction_0(12 downto 0),
      Instruction_addres_0(2 downto 0) => Instruction_addres_0(2 downto 0),
      LOGIC_0 => LOGIC_0,
      OVERFLOW_0 => OVERFLOW_0,
      Reset_0 => Reset_0,
      ZEROO_0 => ZEROO_0
    );
end STRUCTURE;
