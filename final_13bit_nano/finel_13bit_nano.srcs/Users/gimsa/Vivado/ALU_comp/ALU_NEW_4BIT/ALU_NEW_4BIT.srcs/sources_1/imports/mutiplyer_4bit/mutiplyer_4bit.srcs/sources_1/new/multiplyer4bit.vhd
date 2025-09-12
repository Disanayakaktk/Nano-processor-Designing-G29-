----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/26/2025 11:13:50 AM
-- Design Name: 
-- Module Name: multiplyer4bit - Behavioral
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

entity multiplyer4bit is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
       B : in STD_LOGIC_VECTOR (3 downto 0);
       Y : out STD_LOGIC_VECTOR (3 downto 0);
       overflow: out std_logic;
       zero: out std_logic);
end multiplyer4bit;

architecture Behavioral of multiplyer4bit is
component FA
 port (
 A: in std_logic;
  B: in std_logic;
  C_IN: in std_logic;
  S: out std_logic;
  C_OUT: out std_logic);
   end component;
   
SIGNAL a0b0,a1b0,a2b0,a3b0,a0b1,a1b1,a2b1,a3b1,a0b2,a1b2,a2b2,a3b2,a0b3,a1b3,a2b3,a3b3 : std_logic;
   SIGNAL  C_1_0, C_2_0, C_2_1, C_3_0, C_3_1, C_3_2, C_4_0, C_4_1, C_4_2, C_5_0, C_5_1: std_logic;
   SIGNAL  S_2_0, S_3_0, S_3_1, S_4_0, S_4_1, S_5_0: std_logic;
   signal y0,y1,y2,y3,y4,y5,y6,y7 : std_logic;
begin
a0b0 <= A(0) AND B(0);
a1b0 <= A(1) AND B(0);
a2b0 <= A(2) AND B(0);
a3b0 <= A(3) AND B(0);

a0b1 <= A(0) AND B(1);
a1b1 <= A(1) AND B(1);
a2b1 <= A(2) AND B(1);
a3b1 <= A(3) AND B(1);

a0b2 <= A(0) AND B(2);
a1b2 <= A(1) AND B(2);
a2b2 <= A(2) AND B(2);
a3b2 <= A(3) AND B(2);

a0b3 <= A(0) AND B(3);
a1b3 <= A(1) AND B(3);
a2b3 <= A(2) AND B(3);
a3b3 <= A(3) AND B(3);

--FOR Y(0)
y0 <= a0b0;

FA_1_0 : FA
port map(
    A => a1b0,
    B => a0b1,
    C_IN => '0',
    S => y1,
    C_OUT => C_1_0);

--FOR Y(2)    
FA_2_0 : FA
    port map(
        A => a2b0,
        B => a1b1,
        C_IN => C_1_0,
        S => S_2_0,
        C_OUT => C_2_0);
    
FA_2_1 : FA
    port map(
        A => '0',
        B => a0b2,
        C_IN => S_2_0,
        S => y2,
        C_OUT => C_2_1);
    
--FOR Y(3)
FA_3_0 : FA
    port map(
        A => a3b0,
        B => C_2_0,
        C_IN => C_2_1,
        S => S_3_0,
        C_OUT => C_3_0);
        
FA_3_1 : FA
    port map(
        A => a2b1,
        B => a1b2,
        C_IN => S_3_0,
        S => S_3_1,
        C_OUT => C_3_1);
        
FA_3_2 : FA
        port map(
            A => '0',
            B => a0b3,
            C_IN => S_3_1,
            S => y3,
            C_OUT => C_3_2);

--FOR Y(4)
 FA_4_0 : FA
    port map(
        A => C_3_0,
        B => C_3_1,
        C_IN => C_3_2,
        S => S_4_0,
        C_OUT => C_4_0);
        
 FA_4_1 : FA
       port map(
           A => a3b1,
           B => a2b2,
           C_IN => S_4_0,
           S => S_4_1,
           C_OUT => C_4_1);

FA_4_2 : FA
        port map(
            A => '0',
            B => a1b3,
            C_IN => S_4_1,
            S => y4,
            C_OUT => C_4_2);
            
--FOR Y(5)
FA_0_5_0 : FA
    port map(
        A => C_4_0,
        B => C_4_1,
        C_IN => C_4_2,
        S => S_5_0,
        C_OUT => C_5_0);
        
FA_5_1 : FA
       port map(
           A => a3b2,
           B => a2b3,
           C_IN => S_5_0,
           S => y5,
           C_OUT => C_5_1);
           
--FOR Y(6) AND Y(7)
FA_6_1 : FA
    port map(
        A => a3b3,
        B => C_5_0,
        C_IN => C_5_1,
        S => y6,
        C_OUT => y7);
        
overflow <= y4 or y5 or y6 or y7;
zero <= not(y0 or y1 or y2 or y3);

end Behavioral;
