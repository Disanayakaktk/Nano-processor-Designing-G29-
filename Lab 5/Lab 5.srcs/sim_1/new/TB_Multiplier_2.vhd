----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/12/2025 12:04:27 AM
-- Design Name: 
-- Module Name: TB_Multiplier_2 - Behavioral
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

entity TB_Multiplier_2 is
--  Port ( );
end TB_Multiplier_2;

architecture Behavioral of TB_Multiplier_2 is
component Multiplier_2
    Port ( A : in STD_LOGIC_VECTOR (1 downto 0);
           B : in STD_LOGIC_VECTOR (1 downto 0);
           Y : out STD_LOGIC_VECTOR (3 downto 0));
end component;
signal a : std_logic_vector(1 downto 0);
signal b : std_logic_vector(1 downto 0);
signal y : std_logic_vector(3 downto 0);
begin
UUT : Multiplier_2 port map(
    A => a,
    B => b,
    Y => y
    );
process
begin
a <= "00";
b <= "00";
wait for 100 ns;
a <= "01";
b <= "10";
wait for 100 ns;
a <= "10";
b <= "01";
wait for 100 ns;
a <= "10";
b <= "00";
wait for 100 ns;
a <= "10";
b <= "11";
wait;
end process;
end Behavioral;
