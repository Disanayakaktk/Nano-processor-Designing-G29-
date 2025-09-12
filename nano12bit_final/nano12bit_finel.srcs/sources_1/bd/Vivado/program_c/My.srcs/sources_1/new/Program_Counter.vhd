----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/16/2025 09:12:28 AM
-- Design Name: 
-- Module Name: Program_counter - Behavioral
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

-- The IEEE.NUMERIC_STD.ALL library is not strictly needed for this
-- structural implementation unless other parts of a larger design require it.
-- use IEEE.NUMERIC_STD.ALL;

entity Program_counter is
    Port ( Clk            : in  STD_LOGIC;
           Reset          : in  STD_LOGIC;
           address        : out STD_LOGIC_VECTOR (2 downto 0);
           current_signal : in  STD_LOGIC_VECTOR (2 downto 0));
end Program_counter;

architecture Behavioral of Program_counter is

    component D_FF is
        PORT ( D    : in  STD_LOGIC;
               Res  : in  STD_LOGIC;
               Clk  : in  STD_LOGIC;
               Q    : out STD_LOGIC;
               Qbar : out STD_LOGIC );
    end component;

    signal pc_qbar_internal : STD_LOGIC_VECTOR(2 downto 0);

begin

    DFF_bit0 : D_FF
        port map (
            D    => current_signal(0),
            Res  => Reset,
            Clk  => Clk,
            Q    => address(0),
            Qbar => pc_qbar_internal(0)
        );

    DFF_bit1 : D_FF
        port map (
            D    => current_signal(1),
            Res  => Reset,
            Clk  => Clk,
            Q    => address(1),
            Qbar => pc_qbar_internal(1)
        );

    DFF_bit2 : D_FF
        port map (
            D    => current_signal(2),
            Res  => Reset,
            Clk  => Clk,
            Q    => address(2),
            Qbar => pc_qbar_internal(2)
        );

end Behavioral;