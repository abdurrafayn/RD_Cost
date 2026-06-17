`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/17/2025 10:15:33 AM
// Design Name: 
// Module Name: sync_buff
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

// Synchronous reset buffer register
module sync_buff #(parameter DWIDTH = 32) (clk, rst, ld, data_in, data_out);
input logic clk, rst, ld;
input logic [DWIDTH-1:0] data_in;
output logic [DWIDTH-1:0] data_out;

always_ff @(posedge clk) begin
    if (!rst)
        data_out <= '0;
    else if (ld && !(data_in == data_out))
        data_out <= data_in;
end
endmodule
