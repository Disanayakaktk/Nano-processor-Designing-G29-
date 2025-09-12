-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
-- Date        : Mon May 26 14:10:47 2025
-- Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/gimsa/Vivado/finel_13bit_nano/finel_13bit_nano.srcs/sources_1/bd/design_1/ip/design_1_way3_4bit_MUX_0_0/design_1_way3_4bit_MUX_0_0_stub.vhdl
-- Design      : design_1_way3_4bit_MUX_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_way3_4bit_MUX_0_0 is
  Port ( 
    Imidiate_wal : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ALU_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    MUL_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Load_sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Reg_write_data : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

end design_1_way3_4bit_MUX_0_0;

architecture stub of design_1_way3_4bit_MUX_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "Imidiate_wal[3:0],ALU_Ans[3:0],MUL_Ans[3:0],Load_sel[1:0],Reg_write_data[3:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "way3_4bit_MUX,Vivado 2018.1";
begin
end;
