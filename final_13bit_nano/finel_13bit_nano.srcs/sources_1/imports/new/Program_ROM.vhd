----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/16/2025 11:15:07 PM
-- Design Name: 
-- Module Name: Program_ROM - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Program_ROM is
Port (             instruction : out STD_LOGIC_VECTOR (12 downto 0);
           instruction_address : in STD_LOGIC_VECTOR (2 downto 0));
end Program_ROM;

architecture Behavioral of Program_ROM is
type instruction_set is array ( 0 to 7) of STD_LOGIC_VECTOR (12 downto 0);
    constant instr : instruction_set :=(


-- MOVE R5,1
"0101010000001",
-- MOVE R2,5
"0100100000101",
-- ADD R5,R2
"0001010100000",
-- MOV R7,R5
"1001111010000",
"1111110100000",
--"0000000000000",
"1011110100000",
"0000000000000",
"0011110000000"
--"0000000000000"
        );
begin

instruction <=  instr(to_integer(unsigned(instruction_address)))(12 downto 0);


end Behavioral;
