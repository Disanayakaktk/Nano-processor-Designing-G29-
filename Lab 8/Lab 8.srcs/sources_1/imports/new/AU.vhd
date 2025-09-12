----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/25/2025 03:50:16 PM
-- Design Name: 
-- Module Name: AU - Behavioral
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

entity AU is
    Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
           RegSel : in STD_LOGIC;
           Clk : in STD_LOGIC;
           S : out STD_LOGIC_VECTOR (3 downto 0);
           Zero : out STD_LOGIC;
           Carry : out STD_LOGIC);
end AU;

architecture Behavioral of AU is

component Reg
    port( D : in std_logic_vector (3 downto 0);
        En : in std_logic;
        Clk : in std_logic;
        Q : out std_logic_vector (3 downto 0));
end component;

component Decoder_1_2
    port( I : in std_logic;
        Y : out std_logic_vector (1 downto 0));
end component;

component RCA_4
    port(
        A0 : in STD_LOGIC;
        A1 : in STD_LOGIC;
        A2 : in STD_LOGIC;
        A3 : in STD_LOGIC;
        B0 : in STD_LOGIC;
        B1 : in STD_LOGIC;
        B2 : in STD_LOGIC;
        B3 : in STD_LOGIC;
        C_in : in STD_LOGIC;
        S0 : out STD_LOGIC;
        S1 : out STD_LOGIC;
        S2 : out STD_LOGIC;
        S3 : out STD_LOGIC;
        C_out : out STD_LOGIC);
end component;

component Slow_Clk
    port(
        Clk_in : in std_logic;
        Clk_out: out std_logic);
end component;

signal Reg_A_EN, Reg_B_EN, Clk_sig : std_logic;
signal RA, RB, SS : std_logic_vector(3 downto 0);

begin
    Slow_Clk_0 : Slow_Clk
        port map (
             Clk_in => Clk,
             Clk_out => Clk_sig
        );
        
    Reg_A : Reg
        port map (
            D => A,
            En => Reg_A_EN,
            Clk => Clk_sig,
            Q => RA);
    
    Reg_B : Reg
        port map (
            D => A,
            En => Reg_B_EN,
            Clk => Clk_sig,
            Q => RB);
    
    RegSelect : Decoder_1_2
        port map (
            I => RegSel,
            Y(0) => Reg_A_EN,
            Y(1) => Reg_B_EN);
    
    RCA : RCA_4
        port map(
            A0 => RA(0),
            A1 => RA(1),
            A2 => RA(2),
            A3 => RA(3),
            B0 => RB(0),
            B1 => RB(1),
            B2 => RB(2),
            B3 => RB(3),
            C_in => '0',
            S0 => SS(0),
            S1 => SS(1),
            S2 => SS(2),
            S3 => SS(3),
            C_out => Carry);
        Zero <= NOT(SS(0) or SS(1) or SS(2) or SS(3));
        S <= SS;
end Behavioral;
