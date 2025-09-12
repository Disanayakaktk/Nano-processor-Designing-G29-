----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 06:13:03 PM
-- Design Name: 
-- Module Name: TB_FINEL_13BIT - Behavioral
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

entity TB_FINEL_13BIT is
--  Port ( );
end TB_FINEL_13BIT;

architecture Behavioral of TB_FINEL_13BIT is
COMPONENT FINEL_13BIT
Port ( CLK : in STD_LOGIC;
       RESET : in STD_LOGIC;
       OVERFLOW : out STD_LOGIC;
       ZERO : out STD_LOGIC;
       COMP_WORKING : out STD_LOGIC;
       COMP_LOGIC : out STD_LOGIC;
       SS_OUT : out STD_LOGIC_VECTOR (6 downto 0);
       LED_OUT : out STD_LOGIC_VECTOR (3 downto 0));
END COMPONENT;

constant ClockFrequency : integer := 100e6;
constant ClockPiriod : time := 1000 ms/ ClockFrequency;

signal TB_CLK          : STD_LOGIC := '1';
signal TB_RESET        : STD_LOGIC ;
signal TB_OVERFLOW     : STD_LOGIC;
signal TB_ZERO         : STD_LOGIC;
signal TB_COMP_WORKING : STD_LOGIC;
signal TB_COMP_LOGIC   : STD_LOGIC;
signal TB_SS_OUT       : STD_LOGIC_VECTOR (6 downto 0);
signal TB_LED_OUT      : STD_LOGIC_VECTOR (3 downto 0);
begin
UUT : FINEL_13BIT
PORT MAP (
    CLK           => TB_CLK,
        RESET         => TB_RESET,
        OVERFLOW      => TB_OVERFLOW,
        ZERO          => TB_ZERO,
        COMP_WORKING  => TB_COMP_WORKING,
        COMP_LOGIC    => TB_COMP_LOGIC,
        SS_OUT        => TB_SS_OUT,
        LED_OUT       => TB_LED_OUT
    );
    
TB_CLK <= NOT TB_CLK after ClockPiriod/2;

process begin
TB_RESET <= '1';
WAIT FOR 120 ns;

TB_RESET <= '0';
WAIT;
end process;
end Behavioral;
