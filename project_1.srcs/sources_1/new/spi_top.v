`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/07/17 21:24:05
// Design Name: 
// Module Name: spi_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module spi_top(
    input           i_clk               ,
    output          o_spi_clk           ,
    output          o_spi_cs            ,
    output          o_spi_mosi          ,
    input           i_spi_miso                     
);

wire                w_clk_5Mhz          ;
wire                w_clk_5Mhz_lock     ;
wire                w_user_ready        ;
(* mark_debug = "true" *)wire [7:0]          w_user_read_data    ;
(* mark_debug = "true" *)wire                w_user_read_valid   ;

SYSTEM_CLK SYSTEM_CLK_U0
(
    .clk_in1  (i_clk            ),
    .clk_out1 (w_clk_5Mhz       ),  
    .locked   (w_clk_5Mhz_lock  ) 
);

SPI_ILA SPI_ILA_U0 (
	.clk    (w_clk_5Mhz         ),
	.probe0 (o_spi_clk         ),
	.probe1 (o_spi_cs          ),
	.probe2 (o_spi_mosi        ),
	.probe3 (w_user_read_valid  ),
	.probe4 (w_user_read_data   ) 
);

// spi_drive#(
//     .P_DATA_WIDTH        (      8           ),
//     .P_READ_DATA_WIDTH   (      8           ), 
//     .P_CPOL              (      0           ),
//     .P_CPHL              (      0           )
// )   
// spi_drive_u0    
// (                   
//     .i_clk               (w_clk_5Mhz        ),
//     .i_rst               (~w_clk_5Mhz_lock  ),

//     .o_spi_clk           (o_spi_clk         ),
//     .o_spi_cs            (o_spi_cs          ),
//     .o_spi_mosi          (o_spi_mosi        ),
//     .i_spi_miso          (i_spi_miso        ),

//     .i_user_data         (8'h55             ),
//     .i_user_valid        (1                 ),
//     .o_user_ready        (w_user_ready      ),

//     .o_user_read_data    (w_user_read_data  ),
//     .o_user_read_valid   (w_user_read_valid )
// );

endmodule
