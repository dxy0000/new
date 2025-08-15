// Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
// Date        : Mon Jul 17 21:27:25 2023
// Host        : DESKTOP-FPMVU9A running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               f:/Desktop/Git_Work/Class1_Project/Prj_17_SPI/VIVADO/project_1/project_1.srcs/sources_1/ip/SYSTEM_CLK/SYSTEM_CLK_stub.v
// Design      : SYSTEM_CLK
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module SYSTEM_CLK(clk_out1, locked, clk_in1)
/* synthesis syn_black_box black_box_pad_pin="clk_out1,locked,clk_in1" */;
  output clk_out1;
  output locked;
  input clk_in1;
endmodule
