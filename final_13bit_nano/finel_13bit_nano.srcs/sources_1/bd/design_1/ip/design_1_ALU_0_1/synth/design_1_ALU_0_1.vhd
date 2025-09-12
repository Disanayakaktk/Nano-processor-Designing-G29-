-- (c) Copyright 1995-2025 Xilinx, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:user:ALU:1.0
-- IP Revision: 2

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY design_1_ALU_0_1 IS
  PORT (
    R_0 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_2 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_3 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_4 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_5 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_6 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    R_7 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    RegSel_A : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    RegSel_B : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    C_in : IN STD_LOGIC;
    SUM : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    ans_mul : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    OverFlow : OUT STD_LOGIC;
    OverFlow_mul : OUT STD_LOGIC;
    Zero : OUT STD_LOGIC;
    Zero_mul : OUT STD_LOGIC;
    RS_Jp : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
  );
END design_1_ALU_0_1;

ARCHITECTURE design_1_ALU_0_1_arch OF design_1_ALU_0_1 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF design_1_ALU_0_1_arch: ARCHITECTURE IS "yes";
  COMPONENT ALU IS
    PORT (
      R_0 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_2 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_3 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_4 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_5 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_6 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      R_7 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      RegSel_A : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      RegSel_B : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      C_in : IN STD_LOGIC;
      SUM : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      ans_mul : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      OverFlow : OUT STD_LOGIC;
      OverFlow_mul : OUT STD_LOGIC;
      Zero : OUT STD_LOGIC;
      Zero_mul : OUT STD_LOGIC;
      RS_Jp : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
  END COMPONENT ALU;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF design_1_ALU_0_1_arch: ARCHITECTURE IS "ALU,Vivado 2018.1";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF design_1_ALU_0_1_arch : ARCHITECTURE IS "design_1_ALU_0_1,ALU,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF design_1_ALU_0_1_arch: ARCHITECTURE IS "design_1_ALU_0_1,ALU,{x_ipProduct=Vivado 2018.1,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=ALU,x_ipVersion=1.0,x_ipCoreRevision=2,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
BEGIN
  U0 : ALU
    PORT MAP (
      R_0 => R_0,
      R_1 => R_1,
      R_2 => R_2,
      R_3 => R_3,
      R_4 => R_4,
      R_5 => R_5,
      R_6 => R_6,
      R_7 => R_7,
      RegSel_A => RegSel_A,
      RegSel_B => RegSel_B,
      C_in => C_in,
      SUM => SUM,
      ans_mul => ans_mul,
      OverFlow => OverFlow,
      OverFlow_mul => OverFlow_mul,
      Zero => Zero,
      Zero_mul => Zero_mul,
      RS_Jp => RS_Jp
    );
END design_1_ALU_0_1_arch;
