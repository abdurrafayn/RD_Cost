`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NUST Chip Design Centre
// Engineer: Junaid Khan
// 
// Create Date: 01/12/2026 05:11:45 PM
// Design Name: 
// Module Name: pipe_arr_unit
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

// One uint of  the pipe-line grid array for 8x8 hadamard block implement using AND-OR based selection
module pipe_arr_unit (clk, rst, sh_x, row_sel, col_sel, data_R, data_U, data_out);

input logic clk, rst, sh_x, row_sel, col_sel;
input logic [31:0] data_R, data_U;
output logic [31:0] data_out;

logic shift_right, shift_up;
logic [31:0] d_in;
logic en; 

assign shift_right = ~sh_x;
assign shift_up    = sh_x;

assign d_in = {32{shift_right}} & data_R | {32{shift_up}} & data_U;

assign en = row_sel & col_sel;

buff_reg #(32) p (clk, rst, en, d_in, data_out);

endmodule
