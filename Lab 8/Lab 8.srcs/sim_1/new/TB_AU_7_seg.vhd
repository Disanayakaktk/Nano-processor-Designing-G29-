----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/25/2025 05:00:25 PM
-- Design Name: 
-- Module Name: TB_AU_7_seg - Behavioral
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

entity TB_AU_7_seg is
--  Port ( );
end TB_AU_7_seg;

architecture Behavioral of TB_AU_7_seg is
component AU_7_seg
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           RegSel : in STD_LOGIC;
           Clk : in STD_LOGIC;
           S_LED : out STD_LOGIC_VECTOR (3 downto 0);
           S_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
           Zero : out STD_LOGIC;
           Carry : out STD_LOGIC);
end component;

constant ClockFrequency : integer := 100e6;
constant ClockPeriod : time := 1000 ms/ ClockFrequency;

signal a, s_led : std_logic_vector(3 downto 0);
signal s_7seg : std_logic_vector(6 downto 0);
signal regsel, zero, carry : std_logic;
signal clk_in : std_logic := '1';

begin
UUT : AU_7_seg
    port map(
        A => a,
        RegSel => regsel,
        Clk => clk_in,
        S_LED => s_led,
        S_7Seg => s_7seg,
        Zero => zero,
        Carry => carry);
       
clk_in <= NOT clk_in after ClockPeriod/2;

process begin
    a <= "1001";
    regsel <= '0';
    wait for 100ns;
    
    a <= "0000";
    regsel <= '1';
    wait for 100ns;
    
    a <= "0011";
    regsel <= '0';
    wait for 100ns;
    
    a <= "1000";
    regsel <= '1';
    wait;
end process;
end Behavioral;
