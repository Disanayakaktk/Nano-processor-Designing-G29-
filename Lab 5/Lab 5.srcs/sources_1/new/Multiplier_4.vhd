----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/11/2025 02:33:49 PM
-- Design Name: 
-- Module Name: Multiplier_4 - Behavioral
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

entity Multiplier_4 is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           B : in STD_LOGIC_VECTOR (3 downto 0);
           Y : out STD_LOGIC_VECTOR (7 downto 0));
end Multiplier_4;

architecture Behavioral of Multiplier_4 is

component Multiplier_2
    Port ( A : in STD_LOGIC_VECTOR (1 downto 0);
           B : in STD_LOGIC_VECTOR (1 downto 0);
           Y : out STD_LOGIC_VECTOR (3 downto 0));
end component;
component FA
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C_in : in STD_LOGIC;
           S : out STD_LOGIC;
           C_out : out STD_LOGIC);
end component;

signal D0 : std_logic_vector(3 downto 0);
signal D1 : std_logic_vector(3 downto 0);
signal D2 : std_logic_vector(3 downto 0);
signal D3 : std_logic_vector(3 downto 0);
signal S20,C20,S21,C21,S30,C30,S31,C31,S40,C40,S41,C41,S50,C50,S51,C51  : std_logic;
begin
    Multiplier_2_0 : Multiplier_2 port map(
        A => A(1 downto 0),
        B => B(1 downto 0),
        Y => D0
        );
    Multiplier_2_1 : Multiplier_2 port map(
        A => A(3 downto 2),
        B => B(1 downto 0),
        Y => D1  
        );
    Multiplier_2_2 : Multiplier_2 port map(
        A => A(1 downto 0),
        B => B(3 downto 2),
        Y => D2
        );
    Multiplier_2_3 : Multiplier_2 port map(
        A => A(3 downto 2),
        B => B(3 downto 2),
        Y => D3
        );         
    FA_2_0 : FA port map(
        A => D0(2),
        B => D1(0),
        C_in => '0',
        S => S20, 
        C_out => C20            
        );
    FA_2_1 : FA port map(
        A => S20,
        B => D2(0),
        C_in => C20,
        S => S21, 
        C_out => C21  
        );
    FA_3_0 : FA port map(
        A => D0(3),
        B => D1(1),
        C_in => C21,
        S => S30, 
        C_out => C30  
        );
    FA_3_1 : FA port map(
                A => S30,
                B => D2(1),
                C_in => C30,
                S => S31, 
                C_out => C31  
                );
    FA_4_0 : FA port map(
                A => D1(2),
                B => D2(2),
                C_in => C31,
                S => S40, 
                C_out => C40  
                );
    FA_4_1 : FA port map(
                A => S40,
                B => D3(0),
                C_in => C40,
                S => S41, 
                C_out => C41  
                );
    FA_5_0 : FA port map(
                A => D1(3),
                B => D2(3),
                C_in => C41,
                S => S50, 
                C_out => C50  
                );
    FA_5_1 : FA port map(
                A => S50,
                B => D3(1),
                C_in => C50,
                S => S51, 
                C_out => C51  
                );

        
    --Output assignment
    Y(0) <= D0(0);
    Y(1) <= D0(1);
    Y(2) <= S21;
    Y(3) <= S31;
    Y(4) <= S41;
    Y(5) <= S51;
    Y(6) <= D3(2);
    Y(7) <= D3(3);
   
end Behavioral;
