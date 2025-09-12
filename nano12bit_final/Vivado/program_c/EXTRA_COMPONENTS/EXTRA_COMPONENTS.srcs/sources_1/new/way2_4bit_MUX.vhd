----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/18/2025 12:13:16 AM
-- Design Name: 
-- Module Name: way2_4bit_MUX - Behavioral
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

entity way2_4bit_MUX is
Port ( Imidiate_wal : in STD_LOGIC_VECTOR (3 downto 0);
           ALU_Ans : in STD_LOGIC_VECTOR (3 downto 0);
           Load_sel : in STD_LOGIC;
           Reg_write_data : out STD_LOGIC_VECTOR (3 downto 0));
end way2_4bit_MUX;

architecture Behavioral of way2_4bit_MUX is

begin
 process(Imidiate_wal,ALU_Ans,Load_sel)
       begin
       Reg_write_data <= ALU_Ans;
       if (Load_sel = '1') then
           Reg_write_data <= Imidiate_wal ;
       end if;
   end process;

end Behavioral;
