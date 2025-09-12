vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/FA.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/FA_ALU.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/HA.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/HA_ALU.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/Mux_8way_4bit_ALU.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/RCA4_ALU.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/imports/mutiplyer_4bit/mutiplyer_4bit.srcs/sources_1/new/multiplyer4bit.vhd" \
"../../../../../../../Users/gimsa/Vivado/ALU_comp/ALU_NEW_4BIT/ALU_NEW_4BIT.srcs/sources_1/new/ALU.vhd" \
"../../../../ALU_NEW_4BIT.srcs/sources_1/ip/ALU_0/sim/ALU_0.vhd" \


