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
Port (             instruction : out STD_LOGIC_VECTOR (11 downto 0);
           instruction_address : in STD_LOGIC_VECTOR (2 downto 0));
end Program_ROM;

architecture Behavioral of Program_ROM is
type instruction_set is array ( 0 to 7) of STD_LOGIC_VECTOR (11 downto 0);
    constant instr : instruction_set :=(
--        "100010001010", -- MOVI R3, 5 (10 011 000 0101)
--        "100100000001", -- ADD R1, R3 (00 001 011 0000)
--        "010100000000", -- NEG R3 (01 011 000 0000)
--        "000010100000",
--        "110010000111", -- JZR R0, 3 (11 000 000 0011)
--        "110000000011", -- MOVI R1, 3 (10 001 000 0011)
--        "000000000000", -- ADD R3, R1 (00 011 001 0000)
--        "000000000000"

----      MOVI R7,3
--        "101110000011",
----      NEG R7
--        "011110000000",
--        "000000000000",
--        "000000000000",
--        "000000000000",
--        "000000000000",
--        "000000000000",
--        "000000000000"

----MOVE R7,2
--"101110000010",
----MOVE R1,1
--"100010000001",
----ADD R7,R1
--"001110010000",
----JMZ R0,2
--"110000000010",
--"101110000001",
--"000000000000",
--"000000000000",
--"000000000000"

----MOVE R7,2
--"101110000010",
----MOVE R2,3
--"100100000010",
----MOVE R1,1
--"100010000001",
----ADD R7,R2
--"001110100000",
----ADD R7,R2
--"001110100000",
----NEG R1
--"010010000000",
----ADD R7,R1
--"001110010000",
--"000000000000"



----demo COMPARITO
-- MOVE R7,7
"101110000111",
-- MOVE R1,1
"100010000001",
-- NEG R1
"010010000000",
-- ADD R7,R1
"001110010000",
-- JMP R0,3
"110000000011",
"000000000000",
"000000000000",
"000000000000"
        );
begin

instruction <=  instr(to_integer(unsigned(instruction_address)))(11 downto 0);


end Behavioral;
