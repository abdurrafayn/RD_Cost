`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/22/2025 02:14:38 PM
// Design Name: 
// Module Name: OneDTransform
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

// 1D butterfly stage transform 
module OneDTransform (yin, yout);
input logic [31:0] yin [7:0];
output logic [31:0] yout [7:0];
logic signed [31:0] sout [7:0];

assign sout[0] = $signed(yin[0]) + $signed(yin[4]);
assign sout[1] = $signed(yin[0])  - $signed(yin[4]);
assign sout[2] = $signed(yin[1]) + $signed(yin[5]);
assign sout[3] = $signed(yin[1])  - $signed(yin[5]);
assign sout[4] = $signed(yin[2]) + $signed(yin[6]);
assign sout[5] = $signed(yin[2])  - $signed(yin[6]);
assign sout[6] = $signed(yin[3]) + $signed(yin[7]);
assign sout[7] = $signed(yin[3])  - $signed(yin[7]);

assign yout[0] = sout[0];
assign yout[1] = sout[1];
assign yout[2] = sout[2];
assign yout[3] = sout[3];
assign yout[4] = sout[4];
assign yout[5] = sout[5];
assign yout[6] = sout[6];
assign yout[7] = sout[7];

endmodule
