-makelib ies_lib/xil_defaultlib -sv \
  "E:/ProgramFile/VIVADO2017/Vivado/2017.4/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
-endlib
-makelib ies_lib/xpm \
  "E:/ProgramFile/VIVADO2017/Vivado/2017.4/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib ies_lib/xil_defaultlib \
  "../../../../project_1.srcs/sources_1/ip/SYSTEM_CLK/SYSTEM_CLK_clk_wiz.v" \
  "../../../../project_1.srcs/sources_1/ip/SYSTEM_CLK/SYSTEM_CLK.v" \
-endlib
-makelib ies_lib/xil_defaultlib \
  glbl.v
-endlib

