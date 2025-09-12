----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 12:45:04 PM
-- Design Name: 
-- Module Name: MUX_OVERF - Behavioral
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

entity MUX_OVERF is
    Port ( REG_READ : in STD_LOGIC;
           LORD : in STD_LOGIC_VECTOR (1 downto 0);
           ALU_OVERF : in STD_LOGIC;
           MUL_OVERF : in STD_LOGIC;
           ALU_ZERO : in STD_LOGIC;
           MUL_ZERO : in STD_LOGIC;
           OVERFLOW : out STD_LOGIC;
           ZEROO : out STD_LOGIC);
end MUX_OVERF;

architecture Behavioral of MUX_OVERF is

begin
    process(REG_READ, LORD, ALU_OVERF, MUL_OVERF, ALU_ZERO, MUL_ZERO)
begin
    if (REG_READ = '1') then
        if (LORD = "01") then
            OVERFLOW <= '0';
            ZEROO    <= '0';
        elsif (LORD = "11") then
            OVERFLOW <= MUL_OVERF;
            ZEROO    <= MUL_ZERO;
        else
            OVERFLOW <= ALU_OVERF;
            ZEROO    <= ALU_ZERO;
        end if;
    else
        OVERFLOW <= '0';
        ZEROO    <= '0';
    end if;
end process;
end Behavioral;
