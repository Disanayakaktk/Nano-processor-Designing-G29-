----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/25/2025 03:18:24 PM
-- Design Name: 
-- Module Name: TB_LUT_16_7 - Behavioral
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

entity TB_LUT_16_7 is
--  Port ( );
end TB_LUT_16_7;

architecture Behavioral of TB_LUT_16_7 is

component LUT_16_7
Port ( address : in STD_LOGIC_VECTOR (3 downto 0);
           data : out STD_LOGIC_VECTOR (6 downto 0));
end component;

signal Address : STD_LOGIC_VECTOR (3 downto 0);
signal Data : STD_LOGIC_VECTOR (6 downto 0);

begin
UUT : LUT_16_7
PORT MAP (
    address => Address,
    data => Data);
    
process begin
    Address <= "1001";
    WAIT FOR 100 ns;
    
    Address <= "0000";
    WAIT FOR 100 ns;
    
    Address <= "0011";
    WAIT FOR 100 ns;    
    
    Address <= "1000";
    WAIT FOR 100 ns;
    
    Address <= "1110";
    WAIT;
    
end process; 
end Behavioral;
