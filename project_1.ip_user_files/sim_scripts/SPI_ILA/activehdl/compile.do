vlib work
vlib activehdl

vlib activehdl/xil_defaultlib
vlib activehdl/xpm

vmap xil_defaultlib activehdl/xil_defaultlib
vmap xpm activehdl/xpm

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../project_1.srcs/sources_1/ip/SPI_ILA/hdl/verilog" "+incdir+../../../../project_1.srcs/sources_1/ip/SPI_ILA/hdl/verilog" \
"E:/ProgramFile/VIVADO2017/Vivado/2017.4/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"E:/ProgramFile/VIVADO2017/Vivado/2017.4/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93 \
"E:/ProgramFile/VIVADO2017/Vivado/2017.4/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../project_1.srcs/sources_1/ip/SPI_ILA/hdl/verilog" "+incdir+../../../../project_1.srcs/sources_1/ip/SPI_ILA/hdl/verilog" \
"../../../../project_1.srcs/sources_1/ip/SPI_ILA/sim/SPI_ILA.v" \

vlog -work xil_defaultlib \
"glbl.v"

