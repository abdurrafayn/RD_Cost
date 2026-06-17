`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/04/2025 02:17:42 PM
// Design Name: 
// Module Name: HT_4x4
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

// Complete 4x4 Hadamard Transform Unit, taking 16 clocks for 16 residual inputs (4x4 block)
module HT_4x4_datapath (clk, rst, ldw, ldx, ldy, ldc, ld_sat, ld_satn, sh_x, xmux, sh_r, resd_inputs, norm_satd_sum, rst_sat, y_out, sh_amt);
input logic clk, rst, sh_x, xmux, sh_r, rst_sat;
input logic ldw, ldx, ldy, ld_sat, ld_satn, ldc;
input logic [31:0] resd_inputs [3:0];
input logic [1:0] sh_amt;
output logic [31:0] norm_satd_sum;
output logic [31:0] y_out [3:0];

// Interconnecting nets
logic [31:0] wout [3:0], sat_in[3:0]; 
logic [31:0] xout [3:0]; // Stage 1 transform outputs
logic [31:0] reg_grido [7:0]; // reg_grid out
logic [31:0] mux_ht2 [3:0];
logic [31:0] yout [3:0]; // Stage 2 transform outputs
logic [31:0] a_y[3:0]; // Absolute  transform outputs
logic [31:0] sat_a, sat_b; // SAT sum storage
logic [31:0] sat_c, sat_f, sat_n; // SAT Accumulator
logic [31:0] satd_sum_1, satd_sum_2; // Non-normalized sum

// Stage 1 of transform unit (1st 2D transform on a 2x2 block) 
buff_reg #(32) w0 (clk, rst, ldw, resd_inputs[0], wout[0]);
buff_reg #(32) w1 (clk, rst, ldw, resd_inputs[1], wout[1]);
buff_reg #(32) w2 (clk, rst, ldw, resd_inputs[2], wout[2]);
buff_reg #(32) w3 (clk, rst, ldw, resd_inputs[3], wout[3]);
HT_2x2 ht1 (wout[0], wout[1], wout[2], wout[3], xout[0], xout[1], xout[2], xout[3]);

// Stage 2 of transform unit (Pipelined Shift Array)
shift_array #(4) array_grid (clk, rst, ldx, sh_x, xout, reg_grido);
assign mux_ht2[0] =  reg_grido[3];
assign mux_ht2[1] = (!xmux) ? reg_grido[2] : reg_grido[5];
assign mux_ht2[2] = (!xmux) ? reg_grido[1] : reg_grido[6];
assign mux_ht2[3] = (!xmux) ? reg_grido[0] : reg_grido[7];

// Stage 3 of transform unit (2nd 2D Transform on a 2x2 block)  
HT_2x2 ht2 (mux_ht2[0], mux_ht2[1], mux_ht2[2], mux_ht2[3], yout[0], yout[1], yout[2], yout[3]);

// Registering transform coefficients
always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        y_out <= '{default:0};
    else if (ldc)
        y_out <= yout;
end
    
// Take Absolute (Complement) if necessary
assign a_y[0] = yout[0][31] ? (~(yout[0]) +1) : yout[0];
assign a_y[1] = yout[1][31] ? (~(yout[1]) +1) : yout[1];
assign a_y[2] = yout[2][31] ? (~(yout[2]) +1) : yout[2];
assign a_y[3] = yout[3][31] ? (~(yout[3]) +1) : yout[3];

// Stage 4 of transform unit (SATD)
buff_reg #(32) y0 (clk, rst, ldy, (a_y[0]), sat_in[0]);
buff_reg #(32) y1 (clk, rst, ldy, (a_y[1]), sat_in[1]);
buff_reg #(32) y2 (clk, rst, ldy, (a_y[2]), sat_in[2]);
buff_reg #(32) y3 (clk, rst, ldy, (a_y[3]), sat_in[3]);


// First SATD sum
always_comb begin
    sat_a = sat_in[0] + sat_in[1];
end

// Second SATD sum
always_comb begin
    sat_b =  sat_in[2] + sat_in[3];
end

// Third SATD sum
always_comb begin
    sat_c =  sat_a + sat_b; 
end

// Keeping a copy of intermediate satd4_sum
sync_buff #(32) s0 (clk, rst_sat, ld_sat, sat_f, satd_sum_1);
buff_reg #(32) s1 (clk, rst, ld_sat, sat_f, satd_sum_2);

// Final SATD sum 
always_comb begin
    sat_f = sat_c + satd_sum_1;
end

// SATD rounding
always_comb begin
    sat_n = satd_sum_2 + 'h1;
end

// Enable sh_r after SATD rounding to achieve normalization
shift_reg #(32) s2 (clk, rst, ld_satn, sh_r, sh_amt, sat_n, norm_satd_sum);

endmodule
