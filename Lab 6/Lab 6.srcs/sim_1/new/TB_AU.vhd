----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/31/2025 01:08:51 PM
-- Design Name: 
-- Module Name: TB_AU - Behavioral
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

entity TB_AU is
--  Port ( );
end TB_AU;

architecture Behavioral of TB_AU is
component AU
    port( A : in STD_LOGIC_VECTOR (3 downto 0);
          RegSel : in STD_LOGIC;
          Clk : in STD_LOGIC;
          S : out STD_LOGIC_VECTOR (3 downto 0);
          Zero : out STD_LOGIC;
          Carry : out STD_LOGIC); 
end component;

SIGNAL AA, SS : std_logic_vector(3 downto 0);
SIGNAl RegSel, Zero, Carry, Clk : std_logic :='0';
SIGNAL Clk_0 : std_logic := '0';

begin
UUT : AU port map(
    A => AA,
    S => SS,
    Clk => Clk,
    Zero => Zero,
    Carry => Carry,
    RegSel => RegSel);

process begin
    Clk <= not Clk;
    wait for 2 ns;
end process;

process begin

    -- index number in decimal form:= 230153
    -- index number in binary form:= 11 1000 0011 0000 1001
    
    RegSel <= '0';
    AA <= "1001";
    WAIT FOR 50 ns;
    
    RegSel <= '1';
    AA <= "0000";
    WAIT FOR 50 ns;
    
    RegSel <= '0';
    AA <= "0011";
    WAIT FOR 50 ns;
    
    RegSel <= '1';
    AA <= "1000";
    WAIT FOR 50 ns;
        
end process;
end Behavioral;
