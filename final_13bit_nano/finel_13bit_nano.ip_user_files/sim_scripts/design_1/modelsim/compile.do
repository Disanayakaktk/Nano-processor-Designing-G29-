vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../finel_13bit_nano.srcs/Users/gimsa/Vivado/Instruction_dec/Instruction_dec.srcs/sources_1/new/Instruction_decorder.vhd" \
"../../../bd/design_1/ip/design_1_Instruction_decorder_0_0/sim/design_1_Instruction_decorder_0_0.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/FA.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/FA_ALU.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/HA.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/HA_ALU.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/Mux_8way_4bit_ALU.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/RCA4_ALU.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/mutiplyer_4bit.srcs/sources_1/new/multiplyer4bit.vhd" \
"../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/ALU.vhd" \
"../../../bd/design_1/ip/design_1_ALU_0_1/sim/design_1_ALU_0_1.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Decoder_2_to_4.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Decoder_3_to_8.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Reg.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/RegBank.vhd" \
"../../../bd/design_1/ip/design_1_RegBank_0_0/sim/design_1_RegBank_0_0.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/D_FF.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/FA.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/HA.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Program_Counter.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/RCA_4.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Three_Bit_adder.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Two_Three_MUX.vhd" \
"../../../../finel_13bit_nano.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/MY_ONE.vhd" \
"../../../bd/design_1/ip/design_1_Program_counter_0_0/sim/design_1_Program_counter_0_0.vhd" \
"../../../../finel_13bit_nano.srcs/Users/gimsa/Vivado/way3_4bit_MUX/way3_4bit_MUX.srcs/sources_1/new/way3_4bit_MUX.vhd" \
"../../../bd/design_1/ip/design_1_way3_4bit_MUX_0_0/sim/design_1_way3_4bit_MUX_0_0.vhd" \
"../../../../finel_13bit_nano.srcs/Users/gimsa/Vivado/comparitor/comparitor.srcs/sources_1/new/COMPARITER.vhd" \
"../../../bd/design_1/ip/design_1_COMPARITER_0_0/sim/design_1_COMPARITER_0_0.vhd" \
"../../../../finel_13bit_nano.srcs/Users/gimsa/Vivado/MUX_OVERF/MUX_OVERF.srcs/sources_1/new/MUX_OVERF.vhd" \
"../../../bd/design_1/ip/design_1_MUX_OVERF_0_0/sim/design_1_MUX_OVERF_0_0.vhd" \
"../../../bd/design_1/sim/design_1.vhd" \


