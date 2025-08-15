`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/07/17 20:50:55
// Design Name: 
// Module Name: SIM_spi_drive_TB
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


module SIM_spi_drive_TB();

localparam P_CLK_CYCLE = 20;//时钟周期

reg     clk,rst;

initial 
begin
    rst = 'd1;
    #100;
    @(posedge clk)rst = 'd0;
end

always
begin
    clk = 0;
    #(P_CLK_CYCLE/2);
    clk = 1;
    #(P_CLK_CYCLE/2);
end

localparam                              P_OP_TYPE_INS   =   0,
                                        P_OP_READ       =   1,
                                        P_OP_WRITE      =   2;

reg  [31:0]         i_user_op_data ;
reg  [1 :0]         i_user_op_type ;
reg  [15:0]         i_user_op_len  ;
reg  [15:0]         i_user_clk_len ;
reg                 i_user_op_valid;
reg  [7 :0]         i_user_write_data;
reg  [7 :0]         r_user_read_data;

wire                w_spi_clk           ;
wire                w_spi_cs            ;
wire                w_spi_mosi          ;
wire                o_user_op_ready     ;
wire                w_user_active       ;
wire                o_user_write_req    ;
wire [7:0]          o_user_read_data    ;
wire                o_user_read_valid   ;

assign w_user_active = i_user_op_valid & o_user_op_ready;

spi_drive#(
    .P_DATA_WIDTH               (8                  ),
    .P_OP_LEN                   (32                 ),
    .P_READ_DATA_WIDTH          (8                  ), 
    .P_CPOL                     (0                  ),
    .P_CPHL                     (0                  )
)
spi_drive_u0
(                                  
    .i_clk                      (clk                ),
    .i_rst                      (rst                ),
        
    .o_spi_clk                  (),
    .o_spi_cs                   (),
    .o_spi_mosi                 (),
    .i_spi_miso                 (),
        
    .i_user_op_data             (i_user_op_data     ),
    .i_user_op_type             (i_user_op_type     ),
    .i_user_op_len              (i_user_op_len      ),
    .i_user_clk_len             (i_user_clk_len     ),
    .i_user_op_valid            (i_user_op_valid    ),
    .o_user_op_ready            (o_user_op_ready    ),
        
    .i_user_write_data          (i_user_write_data  ),
    .o_user_write_req           (o_user_write_req   ),
        
    .o_user_read_data           (o_user_read_data   ),
    .o_user_read_valid          (o_user_read_valid  )
);


always@(posedge clk,posedge rst)
begin
    if(rst)
        i_user_op_valid <= 'd0;
    else if(o_user_op_ready)
        i_user_op_valid <= 'd1;
    else 
        i_user_op_valid <= 'd0;
end

always@(posedge clk,posedge rst)
begin
    if(rst) begin
        i_user_op_data <= 'd0;
        i_user_op_type <= 'd0;
        i_user_op_len  <= 'd0;
        i_user_clk_len <= 'd0;
    end else if(o_user_op_ready)begin
        i_user_op_data <= {8'h55,8'h01,8'h02,8'h03};
        i_user_op_type <= P_OP_WRITE;
        i_user_op_len  <= 32;
        i_user_clk_len <= 32 + (8 << (2 - 1)); //32 + 8<<(字节个数 - 1) (8*字节数) 32 + 16 = 48 
    end else begin
        i_user_op_data <= i_user_op_data;
        i_user_op_type <= i_user_op_type;
        i_user_op_len  <= i_user_op_len ;
        i_user_clk_len <= i_user_clk_len;
    end
end

always@(posedge clk,posedge rst)
begin
    if(rst)
        i_user_write_data <= 'd0;
    else if(o_user_write_req)
        i_user_write_data <= i_user_write_data + 1;
    else 
        i_user_write_data <= i_user_write_data;
end

always@(posedge clk,posedge rst)
begin
    if(rst)
        r_user_read_data <= 'd0;
    else if(o_user_read_valid)
        r_user_read_data <= o_user_read_data;
    else 
        r_user_read_data <= r_user_read_data;
end

// always@(posedge clk,posedge rst)
// begin
//     if(rst)

//     else if()

//     else if()

//     else 

// end
endmodule
