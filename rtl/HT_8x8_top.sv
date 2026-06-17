`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 01/27/2026 10:30:25 AM
// Design Name: 
// Module Name: HT_8x8_top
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

module HT_8x8_top (clk, rst, start, stop, resd_inputs, satd4_sum, satd8_sum, done_satd4, done_satd8);
input logic clk, rst, start, stop;
input logic [31:0] resd_inputs [7:0];
output logic [31:0] satd4_sum, satd8_sum;
output logic done_satd4, done_satd8;

// Wire logic
logic done_satd4_one;
logic done_satd4_two;
logic [31:0] satd4_sum1, satd4_sum2;
logic [31:0] y [7:0];
logic  ready, valid, valid1,valid2, s_r;
logic rst_sync, sh_g, m_sel, lds, ld_sr, ld_sh;
logic [7:0] row_select, col_select;
logic [1:0] sh_amt;

// 4x4 Tranform instance one
 HT_4x4_top tu1 (.clk, .rst, .start, .stop, .done(done_satd4_one), .resd_inputs(resd_inputs[3:0]), .satd_sum(satd4_sum1), .y_out(y[3:0]), .ready, .valid(valid1));

// 4x4 Tranform instance two
 HT_4x4_top tu2 (.clk, .rst, .start, .stop, .done(done_satd4_two), .resd_inputs(resd_inputs[7:4]), .satd_sum(satd4_sum2), .y_out(y[7:4]), .ready, .valid(valid2));
 
 // 8x8 Transform unit data-path
 HT_8x8_datapath ht8d (.clk, .rst, .rst_sync, .t_coeffs(y), .sh_g, .row_select, .col_select, .m_sel, .lds, .ld_sr, .ld_sh, .s_r, .sh_amt, .satd8_sum);
 
 // 8x8 Transform controller
 HT_8x8_controller ht8c (.clk, .rst, .start, .stop, .rst_sync, .sh_g, .row_select, .col_select, .m_sel, .lds, .ld_sr, .ld_sh, .s_r, .sh_amt, .valid, .ready, .done(done_satd4_one), .done_satd4_sum(done_satd4), .done_satd8_sum(done_satd8));

// Turn the valid on when both transform units have useful data
assign valid = valid1 && valid2;

// SATD sum for a 4x4 pixel block, feed-through mechanism, bypassing the 8x8 pipeline stages
assign satd4_sum = satd4_sum1;

endmodule
