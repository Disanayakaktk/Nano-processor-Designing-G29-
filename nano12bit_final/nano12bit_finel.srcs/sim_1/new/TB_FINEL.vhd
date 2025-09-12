----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/18/2025 03:02:14 PM
-- Design Name: 
-- Module Name: TB_FINEL - Behavioral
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

entity TB_FINEL is
--  Port ( );
end TB_FINEL;

architecture Behavioral of TB_FINEL is
COMPONENT FINEL
Port ( CLK : in STD_LOGIC;
           RESET : in STD_LOGIC;
           OVERFLOW : out STD_LOGIC;
           ZERO : out STD_LOGIC;
           SS_OUT : out STD_LOGIC_VECTOR (6 downto 0);
           LED_OUT : out STD_LOGIC_VECTOR (3 downto 0));
END COMPONENT;

constant ClockFrequency : integer := 25e6;
constant ClockPiriod : time := 1000 ms/ ClockFrequency;

signal TB_CLK      : STD_LOGIC := '0';
signal TB_RESET    : STD_LOGIC;

signal TB_OVERFLOW : STD_LOGIC;
signal TB_ZERO     : STD_LOGIC;
signal TB_SS_OUT   : STD_LOGIC_VECTOR(6 downto 0);
signal TB_LED_OUT  : STD_LOGIC_VECTOR(3 downto 0);
begin

UUT: FINEL
port map (
    CLK      => TB_CLK,
    RESET    => TB_RESET,
    OVERFLOW => TB_OVERFLOW,
    ZERO     => TB_ZERO,
    SS_OUT   => TB_SS_OUT,
    LED_OUT  => TB_LED_OUT
);

TB_CLK <= NOT TB_CLK after ClockPiriod/2;
process begin
TB_RESET <= '1';
WAIT FOR 120 ns;

TB_RESET <= '0';
WAIT;
end process;

end Behavioral;
