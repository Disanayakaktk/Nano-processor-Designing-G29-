onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+ALU_2Mux_0 -L xil_defaultlib -L secureip -O5 xil_defaultlib.ALU_2Mux_0

do {wave.do}

view wave
view structure

do {ALU_2Mux_0.udo}

run -all

endsim

quit -force
