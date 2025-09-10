----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/07/2025 03:05:51 PM
-- Design Name: 
-- Module Name: TB_Mux_8_to_1 - Behavioral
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

entity TB_Mux_8_to_1 is
--  Port ( );
end TB_Mux_8_to_1;

architecture Behavioral of TB_Mux_8_to_1 is
component Mux_8_to_1
    port(S : in std_logic_vector(2 downto 0);
         D : in std_logic_vector(7 downto 0);
         EN : in std_logic;
         Y : out std_logic);
end component;
signal S : std_logic_vector(2 downto 0);
signal D : std_logic_vector(7 downto 0);
signal EN : std_logic;
signal Y : std_logic;

begin
UUT : Mux_8_to_1 PORT MAP(
    S => S,
    D => D,
    EN => EN,
    Y => Y);
process
begin
    EN<='1';
    S<="000";
    D<="11111111";
    WAIT FOR 100 ns;
    S<="001";
    WAIT FOR 100 ns;
    S<="101";
    WAIT FOR 100 ns;
    S<="001";
    WAIT FOR 100 ns;
    S<="001";
    WAIT FOR 100 ns;
    S<="100";
    WAIT FOR 100 ns;
    S<="011";
    WAIT FOR 100 ns;
    EN<='0';
    WAIT;
end process;
end Behavioral;
