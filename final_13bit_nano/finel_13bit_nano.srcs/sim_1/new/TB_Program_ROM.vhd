----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 10:19:22 PM
-- Design Name: 
-- Module Name: TB_Program_ROM - Behavioral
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

entity TB_Program_ROM is
--  Port ( );
end TB_Program_ROM;

architecture Behavioral of TB_Program_ROM is
    COMPONENT Program_ROM
    Port (
        instruction         : out STD_LOGIC_VECTOR (12 downto 0);
        instruction_address : in STD_LOGIC_VECTOR (2 downto 0)
    );
END COMPONENT;

signal TB_instruction         : STD_LOGIC_VECTOR (12 downto 0);
signal TB_instruction_address : STD_LOGIC_VECTOR (2 downto 0);
begin

UUT: Program_ROM
        port map (
            instruction         => TB_instruction,
            instruction_address => TB_instruction_address
        );

process
    begin
    
    TB_instruction_address <= "000";
    WAIT FOR 120 ns;
    TB_instruction_address <= "010";
    wait;
end process;
end Behavioral;
