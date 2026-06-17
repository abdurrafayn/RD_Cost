`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/10/2025 03:35:26 PM
// Design Name: 
// Module Name: shift_DFF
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

// Stores normalized (shifted) SATD sum
module shift_reg #(parameter DWIDTH= 32)(clk, rst, ld, sh_r, sh_amt, data_in, data_out);
input logic clk, rst, ld, sh_r;
input logic [1:0] sh_amt;
input logic [DWIDTH-1:0] data_in;
output logic [DWIDTH-1:0] data_out;

always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        data_out <= 'h0;
    else if (sh_r) begin
        case (sh_amt)  
            2'd1: data_out <= {1'b0, data_out[DWIDTH-1:1]};
            2'd2: data_out <= {2'b00, data_out[DWIDTH-1:2]};
            default: data_out <= data_out;
        endcase
    end
   else if (ld && !(data_in == data_out))
      data_out <= data_in;
end

endmodule
