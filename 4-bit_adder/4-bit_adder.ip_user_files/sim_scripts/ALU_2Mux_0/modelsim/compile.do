vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../../../Users/acer/Downloads/Nanoprocessor project/4-bit_adder/4-bit_adder.srcs/sources_1/imports/new/FA.vhd" \
"../../../../../../Users/acer/Downloads/Nanoprocessor project/4-bit_adder/4-bit_adder.srcs/sources_1/imports/new/HA.vhd" \
"../../../../../../Users/acer/Downloads/Nanoprocessor project/4-bit_adder/4-bit_adder.srcs/sources_1/new/Mux_8way_4bit.vhd" \
"../../../../../../Users/acer/Downloads/Nanoprocessor project/4-bit_adder/4-bit_adder.srcs/sources_1/new/RCA_4.vhd" \
"../../../../../../Users/acer/Downloads/Nanoprocessor project/4-bit_adder/4-bit_adder.srcs/sources_1/new/ALU_2Mux.vhd" \
"../../../../4-bit_adder.srcs/sources_1/ip/ALU_2Mux_0/sim/ALU_2Mux_0.vhd" \


