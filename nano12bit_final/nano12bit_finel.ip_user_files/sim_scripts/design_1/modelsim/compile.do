vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Decoder_2_to_4.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Decoder_3_to_8.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/Reg.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/Nano register bank/Nano register bank.srcs/sources_1/new/RegBank.vhd" \
"../../../bd/design_1/ip/design_1_RegBank_0_0/sim/design_1_RegBank_0_0.vhd" \
"../../../../Vivado/program_c/EXTRA_COMPONENTS/EXTRA_COMPONENTS.srcs/sources_1/new/way2_4bit_MUX.vhd" \
"../../../bd/design_1/ip/design_1_way2_4bit_MUX_0_0/sim/design_1_way2_4bit_MUX_0_0.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/D_FF.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/FA.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/HA.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Program_Counter.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/imports/new/RCA_4.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Three_Bit_adder.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/Two_Three_MUX.vhd" \
"../../../../nano12bit_finel.srcs/sources_1/bd/Vivado/program_c/My.srcs/sources_1/new/MY_ONE.vhd" \
"../../../bd/design_1/ip/design_1_Program_counter_0_0/sim/design_1_Program_counter_0_0.vhd" \
"../../../bd/design_1/sim/design_1.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/nano12bit_final/ALU_FOR12BIT/ALU_FOR12BIT.srcs/sources_1/imports/new/FA_ALU.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/nano12bit_final/ALU_FOR12BIT/ALU_FOR12BIT.srcs/sources_1/imports/new/HA_ALU.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/nano12bit_final/ALU_FOR12BIT/ALU_FOR12BIT.srcs/sources_1/imports/new/Mux_8way_4bit_ALU.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/nano12bit_final/ALU_FOR12BIT/ALU_FOR12BIT.srcs/sources_1/imports/new/RCA4_ALU.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/nano12bit_final/ALU_FOR12BIT/ALU_FOR12BIT.srcs/sources_1/new/ALU_FOR12BIT.vhd" \
"../../../bd/design_1/ip/design_1_ALU_FOR12BIT_0_0/sim/design_1_ALU_FOR12BIT_0_0.vhd" \
"../../../../nano12bit_finel.srcs/Vivado/NEW_12bit_inc_decoder/NEW_12bit_inc_decoder.srcs/sources_1/new/NEW_12BIT_INC_DEC.vhd" \
"../../../bd/design_1/ip/design_1_NEW_12BIT_INC_DEC_0_0/sim/design_1_NEW_12BIT_INC_DEC_0_0.vhd" \


