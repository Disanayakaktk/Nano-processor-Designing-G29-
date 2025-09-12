----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 02:24:50 PM
-- Design Name: 
-- Module Name: FINEL_13BIT - Behavioral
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

entity FINEL_13BIT is
    Port ( CLK : in STD_LOGIC;
       RESET : in STD_LOGIC;
       OVERFLOW : out STD_LOGIC;
       ZERO : out STD_LOGIC;
       COMP_WORKING : out STD_LOGIC;
       COMP_LOGIC : out STD_LOGIC;
       SS_OUT : out STD_LOGIC_VECTOR (6 downto 0);
       LED_OUT : out STD_LOGIC_VECTOR (3 downto 0));
end FINEL_13BIT;

architecture Behavioral of FINEL_13BIT is
component Slow_Clk
    Port ( Clk_in : in STD_LOGIC;
           Clk_out : out STD_LOGIC);
end component;

component design_1
  port (
  COM_WORKING_0 : out STD_LOGIC;
  Clk_0 : in STD_LOGIC;
  Data_Bus_7_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
  Insruction_0 : in STD_LOGIC_VECTOR ( 12 downto 0 );
  Instruction_addres_0 : out STD_LOGIC_VECTOR ( 2 downto 0 );
  LOGIC_0 : out STD_LOGIC;
  OVERFLOW_0 : out STD_LOGIC;
  Reset_0 : in STD_LOGIC;
  ZEROO_0 : out STD_LOGIC
);
end component;

 component Program_ROM
 Port (             instruction : out STD_LOGIC_VECTOR (12 downto 0);
            instruction_address : in STD_LOGIC_VECTOR (2 downto 0));
end component; 

component LUT_16_7
Port ( I : in STD_LOGIC_VECTOR (3 downto 0);
           O : out STD_LOGIC_VECTOR (6 downto 0));
end component; 

SIGNAL Half_Clk_Signal : STD_LOGIC;
SIGNAL REG_7_DATA :STD_LOGIC_VECTOR ( 3 downto 0 );
SIGNAL INSTRUCTION : STD_LOGIC_VECTOR ( 12 downto 0 );
SIGNAL INSTRUCTION_ADDRES : STD_LOGIC_VECTOR ( 2 downto 0 );

begin
Slow_Clk_0 : Slow_Clk
    port map (
        Clk_in => CLK,
        Clk_out => Half_Clk_Signal);
        
Program_ROM_0 : Program_ROM
        port map (
            instruction =>INSTRUCTION,
            instruction_address => INSTRUCTION_ADDRES);
            
design_1_0 : design_1
                port map (
                COM_WORKING_0 => COMP_WORKING,
                Clk_0 => Half_Clk_Signal,
                Data_Bus_7_0 => REG_7_DATA,
                Insruction_0 => INSTRUCTION,
                LOGIC_0 => COMP_LOGIC,
                Instruction_addres_0 => INSTRUCTION_ADDRES,
                OVERFLOW_0 => OVERFLOW,
                Reset_0 => RESET,
                ZEROO_0 => ZERO);
                
LUT_16_7_0 :LUT_16_7
                    port map (
                    I => REG_7_DATA,
                    O => SS_OUT);
   LED_OUT <= REG_7_DATA;                 
                    

end Behavioral;
