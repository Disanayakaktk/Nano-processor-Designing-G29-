----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/15/2025 08:35:34 PM
-- Design Name: 
-- Module Name: TB_RCA_4 - Behavioral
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

entity TB_RCA_4 is
--  Port ( );
end TB_RCA_4;

architecture Behavioral of TB_RCA_4 is

component RCA_4
    Port ( IN_A : in STD_LOGIC_VECTOR (3 downto 0);
           IN_B : in STD_LOGIC_VECTOR (3 downto 0);
           C_in : in STD_LOGIC;
           OUT_SUM : out STD_LOGIC_VECTOR (3 downto 0);
           Zero : out STD_LOGIC;
           Carry : out STD_LOGIC);
end component;

signal in_a, in_b, out_sum : std_logic_vector(3 downto 0);
signal c_in, zero, carry : std_logic;

begin
uut : RCA_4 port map(
        IN_A => in_a,
        IN_B => in_b,
        C_in => c_in,
        OUT_SUM => out_sum,
        Zero => zero,
        Carry => carry);
process begin
    --Add A and B ---
    in_a <= "1001";
    in_b <= "1110";
    C_in <= '0';
    wait for 100ns;
    
    ---Add A and B---
    in_a <= "1000";
    in_b <= "1000";
    C_in <= '0';
    wait for 100ns;
    
    ---Substract B from A ---
    in_a <= "0011";
    in_b <= "1100";
    C_in <= '1';
    wait for 100ns;
    
    ---Negation of A ---
    in_a <= "1010";
    in_b <= "0000";
    C_in <= '0';
    wait;
end process;
end Behavioral;
