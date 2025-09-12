----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 01:37:18 AM
-- Design Name: 
-- Module Name: COMPARITER - Behavioral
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

entity COMPARITER is
    Port ( ALU_ANS : in STD_LOGIC_VECTOR (3 downto 0);
           COM_EN : in STD_LOGIC;
           COM_WORKING : out STD_LOGIC;
           LOGIC : out STD_LOGIC);
end COMPARITER;

architecture Behavioral of COMPARITER is

begin
COM_WORKING <= COM_EN;
LOGIC <= ALU_ANS(3) AND COM_EN;
end Behavioral;
