vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib -64 -incr "+incdir+../../../ipstatic" "+incdir+../../../ipstatic" \
"../../../../project_1.srcs/sources_1/ip/SYSTEM_CLK/SYSTEM_CLK_clk_wiz.v" \
"../../../../project_1.srcs/sources_1/ip/SYSTEM_CLK/SYSTEM_CLK.v" \


vlog -work xil_defaultlib \
"glbl.v"

