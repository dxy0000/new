onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib SYSTEM_CLK_opt

do {wave.do}

view wave
view structure
view signals

do {SYSTEM_CLK.udo}

run -all

quit -force
