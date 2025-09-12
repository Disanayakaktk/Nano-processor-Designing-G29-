----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/18/2025 11:07:14 AM
-- Design Name: 
-- Module Name: Mux_8way_4bit_ALU - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Mux_8way_4bit_ALU is
    Port ( RegSel : in STD_LOGIC_VECTOR (2 downto 0);
       Reg_0 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_1 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_2 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_3 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_4 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_5 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_6 : in STD_LOGIC_VECTOR (3 downto 0);
       Reg_7 : in STD_LOGIC_VECTOR (3 downto 0);
       MuxOut : out STD_LOGIC_VECTOR (3 downto 0));

end Mux_8way_4bit_ALU;

architecture Behavioral of Mux_8way_4bit_ALU is

begin
process(RegSel,Reg_0,Reg_1,Reg_2,Reg_3,Reg_4,Reg_5,Reg_6,Reg_7)
begin
case RegSel is
    when "000" =>
        MuxOut <= Reg_0;
    when "001" =>
        MuxOut <= Reg_1;
    when "010" =>
        MuxOut <= Reg_2;
    when "011" =>
        MuxOut <= Reg_3;
    when "100" =>
        MuxOut <= Reg_4;
    when "101" =>
        MuxOut <= Reg_5;
    when "110" =>
        MuxOut <= Reg_6;
    when "111" =>
        MuxOut <= Reg_7;
    when others =>
        ---This case for error handling---
        MuxOut <= "0000";               
end case; 
end process;

end Behavioral;
