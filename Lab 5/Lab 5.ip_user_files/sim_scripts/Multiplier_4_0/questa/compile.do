vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xil_defaultlib

vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../Lab 5.srcs/Users/acer/Downloads/Lab 3/Lab 3/Lab 3.srcs/sources_1/new/FA.vhd" \
"../../../../Lab 5.srcs/Users/acer/Downloads/Lab 3/Lab 3/Lab 3.srcs/sources_1/new/HA.vhd" \
"../../../../Lab 5.srcs/Users/acer/Downloads/Lab 5/Lab 5.srcs/sources_1/new/Multiplier_2.vhd" \
"../../../../Lab 5.srcs/Users/acer/Downloads/Lab 5/Lab 5.srcs/sources_1/new/Multiplier_4.vhd" \
"../../../../Lab 5.srcs/sources_1/ip/Multiplier_4_0/sim/Multiplier_4_0.vhd" \


