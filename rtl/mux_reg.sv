`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/03/2025 10:20:25 AM
// Design Name: 
// Module Name: mux_reg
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

// Single Shift Array Unit
module mux_reg #(parameter DWIDTH=32)(clk, rst, ld, sel, busR, busU, regOut);
input logic clk, rst, ld, sel;
input logic [DWIDTH-1:0] busR, busU;
output logic [DWIDTH-1:0] regOut;
logic [DWIDTH-1:0] mOut;

// Select right or upward shifted data
assign mOut = (!sel) ? busR : busU;

// Instantiate buff_reg register
buff_reg #(32) b1 (clk, rst, ld, mOut, regOut);

endmodule
