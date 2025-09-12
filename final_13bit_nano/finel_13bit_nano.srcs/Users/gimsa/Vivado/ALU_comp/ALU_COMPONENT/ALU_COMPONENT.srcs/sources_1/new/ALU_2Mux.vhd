----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/17/2025 10:53:00 PM
-- Design Name: 
-- Module Name: ALU_2Mux - Behavioral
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

entity ALU_2Mux is
    Port ( R_0 : in STD_LOGIC_VECTOR (3 downto 0);
           R_1 : in STD_LOGIC_VECTOR (3 downto 0);
           R_2 : in STD_LOGIC_VECTOR (3 downto 0);
           R_3 : in STD_LOGIC_VECTOR (3 downto 0);
           R_4 : in STD_LOGIC_VECTOR (3 downto 0);
           R_5 : in STD_LOGIC_VECTOR (3 downto 0);
           R_6 : in STD_LOGIC_VECTOR (3 downto 0);
           R_7 : in STD_LOGIC_VECTOR (3 downto 0);
           RegSel_A : in STD_LOGIC_VECTOR (2 downto 0);
           RegSel_B : in STD_LOGIC_VECTOR (2 downto 0);
           C_in : in std_logic;
           SUM : out STD_LOGIC_VECTOR (3 downto 0);
           OverFlow : out STD_LOGIC;
           Zero : out STD_LOGIC;
           RS_Jp : out STD_LOGIC_VECTOR (3 downto 0));
end ALU_2Mux;

architecture Behavioral of ALU_2Mux is

component RCA_4
 Port ( IN_A : in STD_LOGIC_VECTOR (3 downto 0);
       IN_B : in STD_LOGIC_VECTOR (3 downto 0);
       C_in : in STD_LOGIC;
       OUT_SUM : out STD_LOGIC_VECTOR (3 downto 0);
       Zero : out STD_LOGIC;
       Carry : out STD_LOGIC);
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

signal MuxA_Out, MuxB_Out : std_logic_vector(3 downto 0);
begin

Mux_A : Mux_8way_4bit
   port map (RegSel => RegSel_A,
        Reg_0 => R_0,
        Reg_1 => R_1,
        Reg_2 => R_2,
        Reg_3 => R_3,
        Reg_4 => R_4,
        Reg_5 => R_5,
        Reg_6 => R_6,
        Reg_7 => R_7,
        MuxOut => MuxA_Out
         );
Mux_B : Mux_8way_4bit
            port map (RegSel => RegSel_B,
                 Reg_0 => R_0,
                 Reg_1 => R_1,
                 Reg_2 => R_2,
                 Reg_3 => R_3,
                 Reg_4 => R_4,
                 Reg_5 => R_5,
                 Reg_6 => R_6,
                 Reg_7 => R_7,
                 MuxOut => MuxB_Out
                  );
RS_Jp <= MuxA_Out;

RCA_4_0 : RCA_4
    port map(
        IN_A => MuxA_Out,
        IN_B => MuxB_Out,
        C_in => C_in,
        OUT_SUM => SUM,
        Zero => Zero,
        Carry => OverFlow
        );

    

end Behavioral;
