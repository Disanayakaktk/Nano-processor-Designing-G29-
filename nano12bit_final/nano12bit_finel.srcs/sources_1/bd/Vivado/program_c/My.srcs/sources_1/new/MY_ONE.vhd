----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/17/2025 01:02:06 AM
-- Design Name: 
-- Module Name: MY_ONE - Behavioral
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

entity MY_ONE is
    Port ( Instruction_addres : out STD_LOGIC_VECTOR (2 downto 0);
            Clk : in STD_LOGIC;
           jump_flag : in STD_LOGIC;
           jump_address : in STD_LOGIC_VECTOR (2 downto 0);
           Reset : in STD_LOGIC);
end MY_ONE;

architecture Behavioral of MY_ONE is
component Program_counter
    Port (             Clk : in STD_LOGIC;
                     Reset : in STD_LOGIC;
                   address : out STD_LOGIC_VECTOR (2 downto 0);
            current_signal :in STD_LOGIC_VECTOR (2 downto 0));
end component;

component Three_Bit_adder
    Port ( current_address : in STD_LOGIC_VECTOR (2 downto 0);
              next_address : out STD_LOGIC_VECTOR (2 downto 0)
            );

end component;
component Two_Three_MUX 
    Port (   jump_address : in STD_LOGIC_VECTOR (2 downto 0);
           normal_address : in STD_LOGIC_VECTOR (2 downto 0);
                jump_flag : in STD_LOGIC;
          correct_address : out STD_LOGIC_VECTOR (2 downto 0));
end component;
--component Program_ROM 
--Port (             instruction : out STD_LOGIC_VECTOR (11 downto 0);
--           instruction_address : in STD_LOGIC_VECTOR (2 downto 0));
--end component;

signal wire_1 : STD_LOGIC_VECTOR (2 downto 0); --PC to PR and 3-bit adder
--signal wire_2 : STD_LOGIC_VECTOR (11 downto 0); -- instruction bus
signal wire_5 : STD_LOGIC_VECTOR (2 downto 0); -- 3-bit adder to mux
signal wire_6 : STD_LOGIC_VECTOR (2 downto 0); -- mux to pc

begin
 Instruction_addres <= wire_1;
 
 PC :Program_counter
 port map(
                      Clk => Clk,
                    Reset => Reset,
                  address => wire_1,
           current_signal => wire_6           
 );
 adder:Three_Bit_adder
 port map(
                current_address =>wire_1,
                   next_address =>wire_5           

 );
  mux:Two_Three_MUX
 port map(
                   jump_address => jump_address,
                 normal_address => wire_5,
                      jump_flag => jump_flag,
                correct_address =>  wire_6           
 );
-- PR:Program_ROM 
--port map(
--                        instruction =>wire_2,
--                instruction_address =>wire_1            
--);
end Behavioral;
