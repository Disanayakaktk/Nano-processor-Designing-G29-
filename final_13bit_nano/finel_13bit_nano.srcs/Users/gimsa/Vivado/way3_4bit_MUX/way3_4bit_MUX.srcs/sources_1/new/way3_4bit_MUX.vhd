----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 12:48:51 AM
-- Design Name: 
-- Module Name: way3_4bit_MUX - Behavioral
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

entity way3_4bit_MUX is
Port ( Imidiate_wal : in STD_LOGIC_VECTOR (3 downto 0);
           ALU_Ans : in STD_LOGIC_VECTOR (3 downto 0);
           MUL_Ans :in STD_LOGIC_VECTOR (3 downto 0);
           Load_sel : in STD_LOGIC_VECTOR (1 downto 0);
           Reg_write_data : out STD_LOGIC_VECTOR (3 downto 0));
end way3_4bit_MUX;

architecture Behavioral of way3_4bit_MUX is

begin
process(Imidiate_wal,ALU_Ans,MUL_Ans,Load_sel)
       begin
       case Load_sel is
        when "01" =>
            Reg_write_data <= Imidiate_wal;
        when "11" =>
            Reg_write_data <= MUL_Ans;
        when others =>
            Reg_write_data <= ALU_Ans;
        end case;
   end process;

end Behavioral;
