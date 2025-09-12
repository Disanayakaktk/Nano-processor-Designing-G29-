onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib ALU_2Mux_0_opt

do {wave.do}

view wave
view structure
view signals

do {ALU_2Mux_0.udo}

run -all

quit -force
