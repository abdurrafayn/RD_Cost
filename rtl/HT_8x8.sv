`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/23/2025 11:45:47 AM
// Design Name: 
// Module Name: HT_8x8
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

// 8x8 Tranform unit using unified architecture comprising of two 4x4 units 
module HT_8x8_datapath (clk, rst, rst_sync, t_coeffs, sh_g, row_select, col_select, m_sel, lds, ld_sr, ld_sh, s_r, sh_amt, satd8_sum);
input logic clk, rst, lds, rst_sync, ld_sr;
input logic ld_sh, s_r, m_sel, sh_g;

input logic [1:0] sh_amt;
input logic [31:0] t_coeffs [7:0];
input logic [7:0] row_select, col_select;
output logic [31:0] satd8_sum;
// mem_w, ld_mbi, ld_mbo;

// Intermediate wire connections
logic [31:0] yz [7:0];
logic [31:0] grid_o [15:0];
logic [31:0] mux_trans_2 [7:0];
logic [31:0] t2_out [7:0];
logic [31:0] abs_trans [7:0];
logic [31:0] buff_2D_o [7:0];
logic [31:0] sum_1, sum_2, sum_3, sum_4;
logic [31:0] s2_sum1, s2_sum2, s3_sum;
logic [31:0] sum_z, sum_r, satd8_sum1, satd8_sum2;
//logic [2:0]   m_iptr, m_optr;

// 1-D pipeline array
//logic [255:0] mem_arr[7:0];

// Hold 4x4 tranform unit coefficients
//logic [255:0] memb_in; 

// Hold mem_array output
//logic [255:0] memb_out;

// First 1-D transform
OneDTransform one_t1 (.yin(t_coeffs), .yout(yz));
 
// Memory buffer rst and initialization
/*
always_ff @(posedge clk or negedge rst) begin
    if (!rst) 
        memb_in <= 'h0;
    else if (ld_mbi)
        memb_in <= {yz[7], yz[6], yz[5], yz[4], yz[3], yz[2], yz[1], yz[0]};
end 

// rst or inc. write pointer
always_ff @(posedge clk or negedge rst) begin
    if (!rst) 
        m_iptr  <= 'h0;
    else if (mem_w)
        m_iptr <= m_iptr + 'h1;
end

// rst or inc. read pointer
always_ff @(posedge clk or negedge rst) begin
    if (!rst) 
        m_optr  <= 'h0;
    else if (ld_mbo)
        m_optr <= m_optr + 'h1;
end

 // Memory Write Block
 always_ff @(posedge clk) begin
    if (mem_w)
        mem_arr[m_iptr] <= memb_in; 
 end

// Memory Read Block
always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        memb_out <= 'h0;
    else if (!mem_w && ld_mbo)
        memb_out <= mem_arr[m_optr];
end
*/
 
// Pipeline grid of 8x8 registers
// shift_array #(8) pipe_grid (.clk, .rst, .ld(ldg), .sh_x(sh_g), .trans_arr_in(yz), .trans_arr_out(grid_o));

pipe_grid_8x8 pipe_grid(.clk, .rst, .sh_x(sh_g), .row_select, .col_select, .pipe_in(yz), .pipe_out(grid_o));

// reg_grid row/col selection
assign mux_trans_2[0] = m_sel ? grid_o[7]   :  grid_o[7];
assign mux_trans_2[1] = m_sel ? grid_o[9]   :  grid_o[6]; 
assign mux_trans_2[2] = m_sel ? grid_o[10] :  grid_o[5];
assign mux_trans_2[3] = m_sel ? grid_o[11] :  grid_o[4];
assign mux_trans_2[4] = m_sel ? grid_o[12] :  grid_o[3];
assign mux_trans_2[5] = m_sel ? grid_o[13] :  grid_o[2];
assign mux_trans_2[6] = m_sel ? grid_o[14] :  grid_o[1];
assign mux_trans_2[7] = m_sel ? grid_o[15] :  grid_o[0];

// Second 1-D transform
//OneDTransform one_t2 (.yin({memb_out[255:224], memb_out[223:192], memb_out[191:160], memb_out[159:128], memb_out[127:65], memb_out[95:64], memb_out[63:32], memb_out[31:0]}), .yout(t2_out));
OneDTransform one_t2 (.yin(mux_trans_2), .yout(t2_out));

// Taking absolute (complement) if necessary
always_comb begin
    for (int i = 0; i < 8; i++) begin
        abs_trans[i] = t2_out[i][31] ? (~(t2_out[i]) + 1) : t2_out[i];
    end
end

// Buffering final stage coefficients
generate 
    genvar v;
    for (v = 0; v < 8; v++) begin : BFF
        buff_reg #(32) b (.clk, .rst, .ld(lds), .data_in(abs_trans[v]), .data_out(buff_2D_o[v]));
    end
endgenerate
 
// Adder tree stage-1
 assign sum_1 = buff_2D_o[0] + buff_2D_o[1];
 assign sum_2 = buff_2D_o[2] + buff_2D_o[3];
 assign sum_3 = buff_2D_o[4] + buff_2D_o[5];
 assign sum_4 = buff_2D_o[6] + buff_2D_o[7];
 
 // Adder tree stage-2
 assign s2_sum1 = sum_1 + sum_2;
 assign s2_sum2 = sum_3 + sum_4;
 
 // Adder tree stage-3
 assign s3_sum = s2_sum1 + s2_sum2;
 
 // Keeping a copy of intermediate satd8_sum, sync_buff is sync. rst
 sync_buff #(32) s_buff (clk, rst_sync, ld_sr, sum_z, satd8_sum1);
 buff_reg #(32) a_buff (clk, rst, ld_sr, sum_z, satd8_sum2);
 
 // Integrating SATD sum for added coefficients
 assign sum_z = s3_sum + satd8_sum1;
 
 // Rounded SATD sum
 assign sum_r = satd8_sum2 + 'h2;
 
 // Right shift SATD sum by 2 for normalization
shift_reg #(32) s2 (clk, rst, ld_sh, s_r, sh_amt, sum_r, satd8_sum);

 
endmodule
