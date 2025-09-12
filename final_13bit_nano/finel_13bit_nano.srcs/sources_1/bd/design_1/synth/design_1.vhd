--Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2018.1 (win64) Build 2188600 Wed Apr  4 18:40:38 MDT 2018
--Date        : Mon May 26 14:33:25 2025
--Host        : DESKTOP-SPALOT0 running 64-bit major release  (build 9200)
--Command     : generate_target design_1.bd
--Design      : design_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1 is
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
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=7,numReposBlks=7,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_Instruction_decorder_0_0 is
  port (
    Reg_read_EN : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Lord_sel : out STD_LOGIC_VECTOR ( 1 downto 0 );
    Imid_val : out STD_LOGIC_VECTOR ( 3 downto 0 );
    RegA_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    RegB_Sel : out STD_LOGIC_VECTOR ( 2 downto 0 );
    AddSub_Sel : out STD_LOGIC;
    Comp_Sel : out STD_LOGIC;
    Reg_Master_Read_En : out STD_LOGIC;
    ChekZero : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Insruction : in STD_LOGIC_VECTOR ( 12 downto 0 );
    JumpFlag : out STD_LOGIC;
    JumpAddres : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  end component design_1_Instruction_decorder_0_0;
  component design_1_ALU_0_1 is
  port (
    R_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_4 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_5 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_6 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    R_7 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    RegSel_A : in STD_LOGIC_VECTOR ( 2 downto 0 );
    RegSel_B : in STD_LOGIC_VECTOR ( 2 downto 0 );
    C_in : in STD_LOGIC;
    SUM : out STD_LOGIC_VECTOR ( 3 downto 0 );
    ans_mul : out STD_LOGIC_VECTOR ( 3 downto 0 );
    OverFlow : out STD_LOGIC;
    OverFlow_mul : out STD_LOGIC;
    Zero : out STD_LOGIC;
    Zero_mul : out STD_LOGIC;
    RS_Jp : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component design_1_ALU_0_1;
  component design_1_RegBank_0_0 is
  port (
    RegSel : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC;
    En : in STD_LOGIC;
    Reset : in STD_LOGIC;
    Data_IN : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_1 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_2 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_3 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_4 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_5 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_6 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Data_Bus_7 : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component design_1_RegBank_0_0;
  component design_1_Program_counter_0_0 is
  port (
    Instruction_addres : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Clk : in STD_LOGIC;
    jump_flag : in STD_LOGIC;
    jump_address : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Reset : in STD_LOGIC
  );
  end component design_1_Program_counter_0_0;
  component design_1_way3_4bit_MUX_0_0 is
  port (
    Imidiate_wal : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ALU_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    MUL_Ans : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Load_sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Reg_write_data : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component design_1_way3_4bit_MUX_0_0;
  component design_1_COMPARITER_0_0 is
  port (
    ALU_ANS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    COM_EN : in STD_LOGIC;
    COM_WORKING : out STD_LOGIC;
    LOGIC : out STD_LOGIC
  );
  end component design_1_COMPARITER_0_0;
  component design_1_MUX_OVERF_0_0 is
  port (
    REG_READ : in STD_LOGIC;
    LORD : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ALU_OVERF : in STD_LOGIC;
    MUL_OVERF : in STD_LOGIC;
    ALU_ZERO : in STD_LOGIC;
    MUL_ZERO : in STD_LOGIC;
    OVERFLOW : out STD_LOGIC;
    ZEROO : out STD_LOGIC
  );
  end component design_1_MUX_OVERF_0_0;
  signal ALU_0_OverFlow : STD_LOGIC;
  signal ALU_0_OverFlow_mul : STD_LOGIC;
  signal ALU_0_RS_Jp : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ALU_0_SUM : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ALU_0_Zero : STD_LOGIC;
  signal ALU_0_Zero_mul : STD_LOGIC;
  signal ALU_0_ans_mul : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal COMPARITER_0_COM_WORKING : STD_LOGIC;
  signal COMPARITER_0_LOGIC : STD_LOGIC;
  signal Clk_0_1 : STD_LOGIC;
  signal Insruction_0_1 : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal Instruction_decorder_0_AddSub_Sel : STD_LOGIC;
  signal Instruction_decorder_0_Comp_Sel : STD_LOGIC;
  signal Instruction_decorder_0_Imid_val : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal Instruction_decorder_0_JumpAddres : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal Instruction_decorder_0_JumpFlag : STD_LOGIC;
  signal Instruction_decorder_0_Lord_sel : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal Instruction_decorder_0_RegA_Sel : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal Instruction_decorder_0_RegB_Sel : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal Instruction_decorder_0_Reg_Master_Read_En : STD_LOGIC;
  signal Instruction_decorder_0_Reg_read_EN : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal MUX_OVERF_0_OVERFLOW : STD_LOGIC;
  signal MUX_OVERF_0_ZEROO : STD_LOGIC;
  signal Program_counter_0_Instruction_addres : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal RegBank_0_Data_Bus_0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_1 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_2 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_3 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_4 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_5 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_6 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal RegBank_0_Data_Bus_7 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal Reset_0_1 : STD_LOGIC;
  signal way3_4bit_MUX_0_Reg_write_data : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk_0 : signal is "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk_0 : signal is "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET Reset_0, CLK_DOMAIN design_1_Clk_0, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of Reset_0 : signal is "xilinx.com:signal:reset:1.0 RST.RESET_0 RST";
  attribute X_INTERFACE_PARAMETER of Reset_0 : signal is "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW";
begin
  COM_WORKING_0 <= COMPARITER_0_COM_WORKING;
  Clk_0_1 <= Clk_0;
  Data_Bus_7_0(3 downto 0) <= RegBank_0_Data_Bus_7(3 downto 0);
  Insruction_0_1(12 downto 0) <= Insruction_0(12 downto 0);
  Instruction_addres_0(2 downto 0) <= Program_counter_0_Instruction_addres(2 downto 0);
  LOGIC_0 <= COMPARITER_0_LOGIC;
  OVERFLOW_0 <= MUX_OVERF_0_OVERFLOW;
  Reset_0_1 <= Reset_0;
  ZEROO_0 <= MUX_OVERF_0_ZEROO;
ALU_0: component design_1_ALU_0_1
     port map (
      C_in => Instruction_decorder_0_AddSub_Sel,
      OverFlow => ALU_0_OverFlow,
      OverFlow_mul => ALU_0_OverFlow_mul,
      RS_Jp(3 downto 0) => ALU_0_RS_Jp(3 downto 0),
      R_0(3 downto 0) => RegBank_0_Data_Bus_0(3 downto 0),
      R_1(3 downto 0) => RegBank_0_Data_Bus_1(3 downto 0),
      R_2(3 downto 0) => RegBank_0_Data_Bus_2(3 downto 0),
      R_3(3 downto 0) => RegBank_0_Data_Bus_3(3 downto 0),
      R_4(3 downto 0) => RegBank_0_Data_Bus_4(3 downto 0),
      R_5(3 downto 0) => RegBank_0_Data_Bus_5(3 downto 0),
      R_6(3 downto 0) => RegBank_0_Data_Bus_6(3 downto 0),
      R_7(3 downto 0) => RegBank_0_Data_Bus_7(3 downto 0),
      RegSel_A(2 downto 0) => Instruction_decorder_0_RegA_Sel(2 downto 0),
      RegSel_B(2 downto 0) => Instruction_decorder_0_RegB_Sel(2 downto 0),
      SUM(3 downto 0) => ALU_0_SUM(3 downto 0),
      Zero => ALU_0_Zero,
      Zero_mul => ALU_0_Zero_mul,
      ans_mul(3 downto 0) => ALU_0_ans_mul(3 downto 0)
    );
COMPARITER_0: component design_1_COMPARITER_0_0
     port map (
      ALU_ANS(3 downto 0) => ALU_0_SUM(3 downto 0),
      COM_EN => Instruction_decorder_0_Comp_Sel,
      COM_WORKING => COMPARITER_0_COM_WORKING,
      LOGIC => COMPARITER_0_LOGIC
    );
Instruction_decorder_0: component design_1_Instruction_decorder_0_0
     port map (
      AddSub_Sel => Instruction_decorder_0_AddSub_Sel,
      ChekZero(3 downto 0) => ALU_0_RS_Jp(3 downto 0),
      Comp_Sel => Instruction_decorder_0_Comp_Sel,
      Imid_val(3 downto 0) => Instruction_decorder_0_Imid_val(3 downto 0),
      Insruction(12 downto 0) => Insruction_0_1(12 downto 0),
      JumpAddres(2 downto 0) => Instruction_decorder_0_JumpAddres(2 downto 0),
      JumpFlag => Instruction_decorder_0_JumpFlag,
      Lord_sel(1 downto 0) => Instruction_decorder_0_Lord_sel(1 downto 0),
      RegA_Sel(2 downto 0) => Instruction_decorder_0_RegA_Sel(2 downto 0),
      RegB_Sel(2 downto 0) => Instruction_decorder_0_RegB_Sel(2 downto 0),
      Reg_Master_Read_En => Instruction_decorder_0_Reg_Master_Read_En,
      Reg_read_EN(2 downto 0) => Instruction_decorder_0_Reg_read_EN(2 downto 0)
    );
MUX_OVERF_0: component design_1_MUX_OVERF_0_0
     port map (
      ALU_OVERF => ALU_0_OverFlow,
      ALU_ZERO => ALU_0_Zero,
      LORD(1 downto 0) => Instruction_decorder_0_Lord_sel(1 downto 0),
      MUL_OVERF => ALU_0_OverFlow_mul,
      MUL_ZERO => ALU_0_Zero_mul,
      OVERFLOW => MUX_OVERF_0_OVERFLOW,
      REG_READ => Instruction_decorder_0_Reg_Master_Read_En,
      ZEROO => MUX_OVERF_0_ZEROO
    );
Program_counter_0: component design_1_Program_counter_0_0
     port map (
      Clk => Clk_0_1,
      Instruction_addres(2 downto 0) => Program_counter_0_Instruction_addres(2 downto 0),
      Reset => Reset_0_1,
      jump_address(2 downto 0) => Instruction_decorder_0_JumpAddres(2 downto 0),
      jump_flag => Instruction_decorder_0_JumpFlag
    );
RegBank_0: component design_1_RegBank_0_0
     port map (
      Clk => Clk_0_1,
      Data_Bus_0(3 downto 0) => RegBank_0_Data_Bus_0(3 downto 0),
      Data_Bus_1(3 downto 0) => RegBank_0_Data_Bus_1(3 downto 0),
      Data_Bus_2(3 downto 0) => RegBank_0_Data_Bus_2(3 downto 0),
      Data_Bus_3(3 downto 0) => RegBank_0_Data_Bus_3(3 downto 0),
      Data_Bus_4(3 downto 0) => RegBank_0_Data_Bus_4(3 downto 0),
      Data_Bus_5(3 downto 0) => RegBank_0_Data_Bus_5(3 downto 0),
      Data_Bus_6(3 downto 0) => RegBank_0_Data_Bus_6(3 downto 0),
      Data_Bus_7(3 downto 0) => RegBank_0_Data_Bus_7(3 downto 0),
      Data_IN(3 downto 0) => way3_4bit_MUX_0_Reg_write_data(3 downto 0),
      En => Instruction_decorder_0_Reg_Master_Read_En,
      RegSel(2 downto 0) => Instruction_decorder_0_Reg_read_EN(2 downto 0),
      Reset => Reset_0_1
    );
way3_4bit_MUX_0: component design_1_way3_4bit_MUX_0_0
     port map (
      ALU_Ans(3 downto 0) => ALU_0_SUM(3 downto 0),
      Imidiate_wal(3 downto 0) => Instruction_decorder_0_Imid_val(3 downto 0),
      Load_sel(1 downto 0) => Instruction_decorder_0_Lord_sel(1 downto 0),
      MUL_Ans(3 downto 0) => ALU_0_ans_mul(3 downto 0),
      Reg_write_data(3 downto 0) => way3_4bit_MUX_0_Reg_write_data(3 downto 0)
    );
end STRUCTURE;
