----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
--
-- Create Date: 02/18/2025 02:07:25 PM
-- Design Name: 
-- Module Name: Circuit2 - Behavioral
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

entity Circuit2 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : in STD_LOGIC;
           GREEN : out STD_LOGIC;
           AMBER : out STD_LOGIC;
           RED : out STD_LOGIC);
end Circuit2;

architecture Behavioral of Circuit2 is


begin
    GREEN <= A AND B AND C;
    AMBER <= (A AND B AND (NOT C)) OR (A AND (NOT B) AND C) OR ((NOT A) AND B AND C);
    RED <= (A AND (NOT B) AND (NOT C)) OR ((NOT A) AND (NOT B) AND C) OR ((NOT A) AND B AND (NOT C)) OR ((NOT A) AND (NOT B) AND (NOT C));
end Behavioral;
