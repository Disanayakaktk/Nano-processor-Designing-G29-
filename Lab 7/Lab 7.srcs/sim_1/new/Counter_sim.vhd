----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/08/2025 09:05:30 AM
-- Design Name: 
-- Module Name: Counter_sim - Behavioral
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

entity Counter_sim is
--  Port ( );
end Counter_sim;

architecture Behavioral of Counter_sim is
component Counter
    Port ( Dir : in STD_LOGIC;
           Res : in STD_LOGIC;
           Clk : in STD_LOGIC;
           Q : out STD_LOGIC_VECTOR (2 downto 0));
end component;

signal dir : STD_LOGIC;
signal res : STD_LOGIC;
signal clk : STD_LOGIC:='0';
signal q   : STD_LOGIC_VECTOR (2 downto 0);

begin
UUT : Counter 
    port map(
         Dir=>dir,
         Res=>res,
         Clk=>clk,
         Q=>q);
process begin
    res <= '1';
    wait for 100ns;
    res <= '0';
    dir <= '0';
    wait; 
end process;

process begin
    clk <= (not clk);
    wait for 5ns;
end process;
end Behavioral;
