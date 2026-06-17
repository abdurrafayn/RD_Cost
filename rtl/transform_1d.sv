`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/02/2025 10:57:06 AM
// Design Name: 
// Module Name: transform_1d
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

// A complete 4x4 Hadamard Matrix Compute Unit (Processeing 2x2 residual pixel block)
module HT_2x2 (
                            w1_in, w2_in,
                            w3_in, w4_in,
                            w1_o, w2_o,
                            w3_o, w4_o
                         );                         
input logic signed [31:0] w1_in, w2_in, w3_in, w4_in;
output logic signed [31:0] w1_o, w2_o, w3_o, w4_o;
logic signed [31:0] s1_o, s2_o, s3_o, s4_o;  


// First Butterfly Stage, compute intermediate coefficients (row wise)
assign s1_o =  w1_in + w3_in;
assign s2_o =  w2_in + w4_in;
assign s3_o =  w1_in  -  w3_in;
assign s4_o =  w2_in  - w4_in;

// Second Butterfly Stage, Apply transform (column wise)
assign w1_o =  s1_o + s2_o;
assign w2_o =  s1_o  - s2_o;
assign w3_o =  s3_o + s4_o;
assign w4_o =  s3_o  - s4_o; 


endmodule
