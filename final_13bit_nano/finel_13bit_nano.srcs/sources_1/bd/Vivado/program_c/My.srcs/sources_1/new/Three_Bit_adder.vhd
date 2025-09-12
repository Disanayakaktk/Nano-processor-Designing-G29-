----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/16/2025 11:44:22 PM
-- Design Name: 
-- Module Name: Three_Bit_adder - Behavioral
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

entity Three_Bit_adder is
    Port ( current_address : in  STD_LOGIC_VECTOR (2 downto 0);
           next_address    : out STD_LOGIC_VECTOR (2 downto 0)
         );
end Three_Bit_adder;

architecture Behavioral  of Three_Bit_adder is

    component RCA_4 is
        Port ( A0    : in  STD_LOGIC;
               A1    : in  STD_LOGIC;
               A2    : in  STD_LOGIC;
               A3    : in  STD_LOGIC;
               B0    : in  STD_LOGIC;
               B1    : in  STD_LOGIC;
               B2    : in  STD_LOGIC;
               B3    : in  STD_LOGIC;
               C_in  : in  STD_LOGIC;
               S0    : out STD_LOGIC;
               S1    : out STD_LOGIC;
               S2    : out STD_LOGIC;
               S3    : out STD_LOGIC;
               C_out : out STD_LOGIC);
    end component;

    signal rca_A_input  : STD_LOGIC_VECTOR(3 downto 0);
    signal rca_B_input  : STD_LOGIC_VECTOR(3 downto 0);
    signal rca_S_output : STD_LOGIC_VECTOR(3 downto 0);
    signal rca_C_in     : STD_LOGIC;
    signal rca_C_out    : STD_LOGIC;

begin

    rca_A_input(2 downto 0) <= current_address;
    rca_A_input(3)          <= '0';

    rca_B_input <= "0001";

    rca_C_in <= '0';

    RCA_4_inst : RCA_4
        port map (
            A0    => rca_A_input(0),
            A1    => rca_A_input(1),
            A2    => rca_A_input(2),
            A3    => rca_A_input(3),
            B0    => rca_B_input(0),
            B1    => rca_B_input(1),
            B2    => rca_B_input(2),
            B3    => rca_B_input(3),
            C_in  => rca_C_in,
            S0    => rca_S_output(0),
            S1    => rca_S_output(1),
            S2    => rca_S_output(2),
            S3    => rca_S_output(3),
            C_out => rca_C_out
        );

    next_address <= rca_S_output(2 downto 0);

end Behavioral ;
