onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib SPI_ILA_opt

do {wave.do}

view wave
view structure
view signals

do {SPI_ILA.udo}

run -all

quit -force
