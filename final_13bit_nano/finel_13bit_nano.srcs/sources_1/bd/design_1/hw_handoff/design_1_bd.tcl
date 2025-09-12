
################################################################
# This is a generated script based on design: design_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2018.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7a35tcpg236-1
   set_property BOARD_PART digilentinc.com:basys3:part0:1.2 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set COM_WORKING_0 [ create_bd_port -dir O COM_WORKING_0 ]
  set Clk_0 [ create_bd_port -dir I -type clk Clk_0 ]
  set Data_Bus_7_0 [ create_bd_port -dir O -from 3 -to 0 Data_Bus_7_0 ]
  set Insruction_0 [ create_bd_port -dir I -from 12 -to 0 Insruction_0 ]
  set Instruction_addres_0 [ create_bd_port -dir O -from 2 -to 0 Instruction_addres_0 ]
  set LOGIC_0 [ create_bd_port -dir O LOGIC_0 ]
  set OVERFLOW_0 [ create_bd_port -dir O OVERFLOW_0 ]
  set Reset_0 [ create_bd_port -dir I -type rst Reset_0 ]
  set ZEROO_0 [ create_bd_port -dir O ZEROO_0 ]

  # Create instance: ALU_0, and set properties
  set ALU_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:ALU:1.0 ALU_0 ]

  # Create instance: COMPARITER_0, and set properties
  set COMPARITER_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:COMPARITER:1.0 COMPARITER_0 ]

  # Create instance: Instruction_decorder_0, and set properties
  set Instruction_decorder_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:Instruction_decorder:1.0 Instruction_decorder_0 ]

  # Create instance: MUX_OVERF_0, and set properties
  set MUX_OVERF_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:MUX_OVERF:1.0 MUX_OVERF_0 ]

  # Create instance: Program_counter_0, and set properties
  set Program_counter_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:Program_counter:1.0 Program_counter_0 ]

  # Create instance: RegBank_0, and set properties
  set RegBank_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:RegBank:1.0 RegBank_0 ]

  # Create instance: way3_4bit_MUX_0, and set properties
  set way3_4bit_MUX_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:way3_4bit_MUX:1.0 way3_4bit_MUX_0 ]

  # Create port connections
  connect_bd_net -net ALU_0_OverFlow [get_bd_pins ALU_0/OverFlow] [get_bd_pins MUX_OVERF_0/ALU_OVERF]
  connect_bd_net -net ALU_0_OverFlow_mul [get_bd_pins ALU_0/OverFlow_mul] [get_bd_pins MUX_OVERF_0/MUL_OVERF]
  connect_bd_net -net ALU_0_RS_Jp [get_bd_pins ALU_0/RS_Jp] [get_bd_pins Instruction_decorder_0/ChekZero]
  connect_bd_net -net ALU_0_SUM [get_bd_pins ALU_0/SUM] [get_bd_pins COMPARITER_0/ALU_ANS] [get_bd_pins way3_4bit_MUX_0/ALU_Ans]
  connect_bd_net -net ALU_0_Zero [get_bd_pins ALU_0/Zero] [get_bd_pins MUX_OVERF_0/ALU_ZERO]
  connect_bd_net -net ALU_0_Zero_mul [get_bd_pins ALU_0/Zero_mul] [get_bd_pins MUX_OVERF_0/MUL_ZERO]
  connect_bd_net -net ALU_0_ans_mul [get_bd_pins ALU_0/ans_mul] [get_bd_pins way3_4bit_MUX_0/MUL_Ans]
  connect_bd_net -net COMPARITER_0_COM_WORKING [get_bd_ports COM_WORKING_0] [get_bd_pins COMPARITER_0/COM_WORKING]
  connect_bd_net -net COMPARITER_0_LOGIC [get_bd_ports LOGIC_0] [get_bd_pins COMPARITER_0/LOGIC]
  connect_bd_net -net Clk_0_1 [get_bd_ports Clk_0] [get_bd_pins Program_counter_0/Clk] [get_bd_pins RegBank_0/Clk]
  connect_bd_net -net Insruction_0_1 [get_bd_ports Insruction_0] [get_bd_pins Instruction_decorder_0/Insruction]
  connect_bd_net -net Instruction_decorder_0_AddSub_Sel [get_bd_pins ALU_0/C_in] [get_bd_pins Instruction_decorder_0/AddSub_Sel]
  connect_bd_net -net Instruction_decorder_0_Comp_Sel [get_bd_pins COMPARITER_0/COM_EN] [get_bd_pins Instruction_decorder_0/Comp_Sel]
  connect_bd_net -net Instruction_decorder_0_Imid_val [get_bd_pins Instruction_decorder_0/Imid_val] [get_bd_pins way3_4bit_MUX_0/Imidiate_wal]
  connect_bd_net -net Instruction_decorder_0_JumpAddres [get_bd_pins Instruction_decorder_0/JumpAddres] [get_bd_pins Program_counter_0/jump_address]
  connect_bd_net -net Instruction_decorder_0_JumpFlag [get_bd_pins Instruction_decorder_0/JumpFlag] [get_bd_pins Program_counter_0/jump_flag]
  connect_bd_net -net Instruction_decorder_0_Lord_sel [get_bd_pins Instruction_decorder_0/Lord_sel] [get_bd_pins MUX_OVERF_0/LORD] [get_bd_pins way3_4bit_MUX_0/Load_sel]
  connect_bd_net -net Instruction_decorder_0_RegA_Sel [get_bd_pins ALU_0/RegSel_A] [get_bd_pins Instruction_decorder_0/RegA_Sel]
  connect_bd_net -net Instruction_decorder_0_RegB_Sel [get_bd_pins ALU_0/RegSel_B] [get_bd_pins Instruction_decorder_0/RegB_Sel]
  connect_bd_net -net Instruction_decorder_0_Reg_Master_Read_En [get_bd_pins Instruction_decorder_0/Reg_Master_Read_En] [get_bd_pins MUX_OVERF_0/REG_READ] [get_bd_pins RegBank_0/En]
  connect_bd_net -net Instruction_decorder_0_Reg_read_EN [get_bd_pins Instruction_decorder_0/Reg_read_EN] [get_bd_pins RegBank_0/RegSel]
  connect_bd_net -net MUX_OVERF_0_OVERFLOW [get_bd_ports OVERFLOW_0] [get_bd_pins MUX_OVERF_0/OVERFLOW]
  connect_bd_net -net MUX_OVERF_0_ZEROO [get_bd_ports ZEROO_0] [get_bd_pins MUX_OVERF_0/ZEROO]
  connect_bd_net -net Program_counter_0_Instruction_addres [get_bd_ports Instruction_addres_0] [get_bd_pins Program_counter_0/Instruction_addres]
  connect_bd_net -net RegBank_0_Data_Bus_0 [get_bd_pins ALU_0/R_0] [get_bd_pins RegBank_0/Data_Bus_0]
  connect_bd_net -net RegBank_0_Data_Bus_1 [get_bd_pins ALU_0/R_1] [get_bd_pins RegBank_0/Data_Bus_1]
  connect_bd_net -net RegBank_0_Data_Bus_2 [get_bd_pins ALU_0/R_2] [get_bd_pins RegBank_0/Data_Bus_2]
  connect_bd_net -net RegBank_0_Data_Bus_3 [get_bd_pins ALU_0/R_3] [get_bd_pins RegBank_0/Data_Bus_3]
  connect_bd_net -net RegBank_0_Data_Bus_4 [get_bd_pins ALU_0/R_4] [get_bd_pins RegBank_0/Data_Bus_4]
  connect_bd_net -net RegBank_0_Data_Bus_5 [get_bd_pins ALU_0/R_5] [get_bd_pins RegBank_0/Data_Bus_5]
  connect_bd_net -net RegBank_0_Data_Bus_6 [get_bd_pins ALU_0/R_6] [get_bd_pins RegBank_0/Data_Bus_6]
  connect_bd_net -net RegBank_0_Data_Bus_7 [get_bd_ports Data_Bus_7_0] [get_bd_pins ALU_0/R_7] [get_bd_pins RegBank_0/Data_Bus_7]
  connect_bd_net -net Reset_0_1 [get_bd_ports Reset_0] [get_bd_pins Program_counter_0/Reset] [get_bd_pins RegBank_0/Reset]
  connect_bd_net -net way3_4bit_MUX_0_Reg_write_data [get_bd_pins RegBank_0/Data_IN] [get_bd_pins way3_4bit_MUX_0/Reg_write_data]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


