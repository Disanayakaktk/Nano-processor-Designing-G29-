-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Sun May 18 11:25:45 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               e:/Vivado/nano12bit_finel/nano12bit_finel.srcs/sources_1/bd/design_1/ip/design_1_Program_counter_0_0/design_1_Program_counter_0_0_stub.vhdl
-- Design      : design_1_Program_counter_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_Program_counter_0_0 is
  Port ( 
    Instruction_addres : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Reset : in STD_LOGIC
  );

end design_1_Program_counter_0_0;

architecture stub of design_1_Program_counter_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "Instruction_addres[2:0],Clk,jump_flag,jump_address[2:0],Reset";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "MY_ONE,Vivado 2018.1";
begin
end;
