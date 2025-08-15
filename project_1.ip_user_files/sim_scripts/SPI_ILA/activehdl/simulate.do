onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+SPI_ILA -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.SPI_ILA xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {SPI_ILA.udo}

run -all

endsim

quit -force
