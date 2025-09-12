----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/17/2025 03:52:34 PM
-- Design Name: 
-- Module Name: bit12_inc_decoder - Behavioral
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

entity bit12_inc_decoder is
   Port ( Reg_read_EN : out STD_LOGIC_VECTOR (2 downto 0);
        Lord_sel : out STD_LOGIC;
        Imid_val : out STD_LOGIC_VECTOR (3 downto 0);
        RegA_Sel : out STD_LOGIC_VECTOR (2 downto 0);
        RegB_Sel : out STD_LOGIC_VECTOR (2 downto 0);
--           OPR : out STD_LOGIC_VECTOR (2 downto 0);
        AddSub_Sel : out STD_LOGIC;
        Reg_Master_Read_En : out STD_LOGIC;
        ChekZero : in STD_LOGIC_VECTOR (3 downto 0);
        Insruction : in STD_LOGIC_VECTOR (11 downto 0);
        JumpFlag : out STD_LOGIC;
        JumpAddres : out STD_LOGIC_VECTOR (2 downto 0));
end bit12_inc_decoder;

architecture Behavioral of bit12_inc_decoder is

begin
process (Insruction) begin

    if(Insruction(11 downto 10) ="11") then
        Reg_Master_Read_En <='0';
        if(ChekZero ="0000") then
            JumpFlag <= '1';
        else
            JumpFlag <= '0';
        end if;
    else
        Reg_Master_Read_En <='1';
        JumpFlag <= '0';
    end if;
        
    RegA_Sel <=Insruction(9 downto 7);
    RegB_Sel <= Insruction(6 downto 4);
    Reg_read_EN <= Insruction(9 downto 7);
    Lord_sel <= Insruction(11);
    Imid_val <= Insruction(3 downto 0);
    AddSub_Sel <= Insruction(10);
    JumpAddres <= Insruction(2 downto 0);
    
end process;

end Behavioral;
