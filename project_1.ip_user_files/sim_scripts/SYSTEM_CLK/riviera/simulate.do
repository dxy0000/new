onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+SYSTEM_CLK -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.SYSTEM_CLK xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {SYSTEM_CLK.udo}

run -all

endsim

quit -force
