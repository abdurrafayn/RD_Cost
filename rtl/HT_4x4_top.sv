`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/16/2025 10:10:38 AM
// Design Name: 
// Module Name: HT_Top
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

module HT_4x4_top (clk, rst, start, stop, done, resd_inputs, satd_sum, y_out, ready, valid);
input logic clk, rst, start, stop, ready;
input logic [31:0] resd_inputs [3:0]; 
output logic done, valid;
output logic [31:0] satd_sum;
output logic [31:0] y_out [3:0];

// Wires for internal logic
logic ldw, ldx, ldy, ldc, c_valid;
logic  ld_sat, ld_satn;
logic sh_x, xmux, sh_r, rst_sat;
logic [1:0] sh_amt; 

// Datapath 
HT_4x4_datapath ht_d (.clk, .rst, .ldw, .ldx, .ldy, .ldc, .ld_sat, .ld_satn, .sh_x, .xmux, .sh_r, .resd_inputs, .norm_satd_sum(satd_sum), .rst_sat, .y_out, .sh_amt);

// Controller 
HT_4x4_controller ht_c (.clk, .rst, .ldw, .ldx, .ldy, .ldc, .ld_sat, .ld_satn, .sh_x, .xmux, .sh_r, .start, .stop, .done, .rst_sat, .sh_amt, .valid(c_valid));

// Valid-Ready handshake on sender side
always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        valid <= 1'b0;
    else if (valid && ready)
        valid <= 1'b0;
    else if (c_valid)
        valid  <= 1'b1;
end

endmodule
