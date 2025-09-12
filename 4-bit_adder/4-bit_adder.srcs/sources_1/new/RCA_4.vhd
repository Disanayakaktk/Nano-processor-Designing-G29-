----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/15/2025 06:14:23 PM
-- Design Name: 
-- Module Name: RCA_4 - Behavioral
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

entity RCA_4 is
    Port ( IN_A : in STD_LOGIC_VECTOR (3 downto 0);
           IN_B : in STD_LOGIC_VECTOR (3 downto 0);
           C_in : in STD_LOGIC;
           OUT_SUM : out STD_LOGIC_VECTOR (3 downto 0);
           Zero : out STD_LOGIC;
           Carry : out STD_LOGIC);
         
end RCA_4;

architecture Behavioral of RCA_4 is

component FA
    port(
    A : in std_logic;
    B : in std_logic;
    C_in : in std_logic;
    S : out std_logic;
    C_out : out std_logic);
end component;

component Mux_8way_4bit
    Port ( RegSel : in STD_LOGIC_VECTOR (2 downto 0);
           Reg_0 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_1 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_2 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_3 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_4 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_5 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_6 : in STD_LOGIC_VECTOR (3 downto 0);
           Reg_7 : in STD_LOGIC_VECTOR (3 downto 0);
           MuxOut : out STD_LOGIC_VECTOR (3 downto 0));
end component;


SIGNAL FA0_C, FA1_C, FA2_C, FA3_C : std_logic;
SIGNAL XA0, XA1, XA2, XA3 : STD_LOGIC;
SIGNAL SUM : STD_LOGIC_VECTOR (3 downto 0);

begin
    ---Get XOR of A---
    XA0 <= IN_A(0) XOR C_in;
    XA1 <= IN_A(1) XOR C_in;
    XA2 <= IN_A(2) XOR C_in;
    XA3 <= IN_A(3) XOR C_in;
    
    FA0 : FA
        port map(
            A => XA0,
            B => IN_B(0),
            C_in => C_in,
            S => SUM(0),
            C_out => FA0_C);
            
    FA1 : FA
        port map(
            A => XA1,
            B => IN_B(1),
            C_in => FA0_C,
            S => SUM(1),
            C_out => FA1_C);
            
    FA2 : FA
        port map(
            A => XA2,
            B => IN_B(2),
            C_in => FA1_C,
            S => SUM(2),
            C_out => FA2_C);
            
    FA3 : FA
        port map(
            A => XA3,
            B => IN_B(3),
            C_in => FA2_C,
            S => SUM(3),
            C_out => Carry);
    Zero <= NOT(SUM(0) or SUM(1) or SUM(2) or SUM(3));
    OUT_SUM <= SUM;

end Behavioral;
