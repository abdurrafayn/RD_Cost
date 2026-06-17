`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/02/2025 10:16:41 AM
// Design Name: 
// Module Name: buff_reg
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

// Single DFF-based register
module buff_reg #(parameter DWIDTH=32)(clk, rst, ld, data_in, data_out);
input logic clk, rst, ld;
input logic  [DWIDTH-1:0] data_in;
output logic [DWIDTH-1:0] data_out;

always_ff  @(posedge clk or negedge rst) begin
    if (!rst)
            data_out <= 'h0;
    else if (ld && !(data_in == data_out))
            data_out <= data_in;
end
endmodule

















