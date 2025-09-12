----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/17/2025 12:14:00 AM
-- Design Name: 
-- Module Name: Two_Three_MUX - Behavioral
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

entity Two_Three_MUX is
    Port ( jump_address : in STD_LOGIC_VECTOR (2 downto 0);
           normal_address : in STD_LOGIC_VECTOR (2 downto 0);
           jump_flag : in STD_LOGIC;
           correct_address : out STD_LOGIC_VECTOR (2 downto 0));
end Two_Three_MUX;

architecture Behavioral of Two_Three_MUX is

begin
    process(jump_address,normal_address,jump_flag)
        begin
        correct_address <= normal_address;
        if (jump_flag = '1') then
            correct_address <= jump_address ;
        end if;
    end process;
end Behavioral;
