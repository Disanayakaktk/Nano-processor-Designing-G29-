----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/25/2025 01:19:36 PM
-- Design Name: 
-- Module Name: LUT_16_7 - Behavioral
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
use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity LUT_16_7 is
    Port ( address : in STD_LOGIC_VECTOR (3 downto 0);
           data : out STD_LOGIC_VECTOR (6 downto 0));
end LUT_16_7;

architecture Behavioral of LUT_16_7 is

type rom_type is array (0 to 15) of std_logic_vector(6 downto 0);
    signal sevenSegment_ROM : rom_type := (
                                    --0--
                                    "1000000", 
                                    --1--
                                    "1111001",
                                    --2--
                                    "0100100",
                                    --3--
                                    "0110000",
                                    --4--
                                    "0011001",
                                    --5--
                                    "0010010",
                                    --6--
                                    "0000010",
                                    --7--
                                    "1111000",
                                    --8--
                                    "0000000",
                                    --9--
                                    "0010000",
                                    --a--
                                    "0001000",
                                    --b--
                                    "0000011",
                                    --c--
                                    "1000110",
                                    --d--
                                    "0100001",
                                    --e--
                                    "0000110",
                                    --f--
                                    "0001110");
begin
    data <= sevenSegment_ROM(to_integer(unsigned(address)));

end Behavioral;
