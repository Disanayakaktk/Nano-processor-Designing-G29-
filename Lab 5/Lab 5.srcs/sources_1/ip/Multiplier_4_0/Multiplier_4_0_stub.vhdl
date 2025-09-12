-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Sat May 24 11:17:36 2025
-- Host        : DESKTOP-KNQFSEA running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {c:/Users/acer/Downloads/Lab 5/Lab
--               5.srcs/sources_1/ip/Multiplier_4_0/Multiplier_4_0_stub.vhdl}
-- Design      : Multiplier_4_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Multiplier_4_0 is
  Port ( 
    A : in STD_LOGIC_VECTOR ( 3 downto 0 );
    B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Y : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );

end Multiplier_4_0;

architecture stub of Multiplier_4_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "A[3:0],B[3:0],Y[7:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "Multiplier_4,Vivado 2018.2";
begin
end;
