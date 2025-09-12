onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+Multiplier_4_0 -L xil_defaultlib -L secureip -O5 xil_defaultlib.Multiplier_4_0

do {wave.do}

view wave
view structure

do {Multiplier_4_0.udo}

run -all

endsim

quit -force
