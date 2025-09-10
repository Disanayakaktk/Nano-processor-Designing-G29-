----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/12/2025 12:21:15 AM
-- Design Name: 
-- Module Name: TB_Multiplier_4 - Behavioral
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

entity TB_Multiplier_4 is
--  Port ( );
end TB_Multiplier_4;

architecture Behavioral of TB_Multiplier_4 is
component Multiplier_4
    Port ( A : in std_logic_vector(3 downto 0);
           B : in std_logic_vector(3 downto 0);
           Y : out std_logic_vector(7 downto 0));
end component;

signal a : std_logic_vector(3 downto 0);
signal b : std_logic_vector(3 downto 0);
signal y : std_logic_vector(7 downto 0);

begin
UUT : Multiplier_4 port map(
            A => a,
            B => b,
            Y => y);
process
begin
a <= "0000";
b <= "0000";
wait for 100 ns;
a <= "1001";
b <= "0110";
wait for 100 ns;
a <= "0100";
b <= "1100";
wait for 100 ns;
a <= "1110";
b <= "0001";
wait for 100 ns;
a <= "0011";
b <= "0100";
wait;
end process;
end Behavioral;
