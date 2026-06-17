`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/02/2025 04:59:41 PM
// Design Name: 
// Module Name: shift_array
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

// A parametrized grid of pipelined registers
module shift_array #(parameter grid_bounds = 4) (clk, rst, ld, sh_x, trans_arr_in, trans_arr_out);
input logic clk, rst, ld, sh_x;
input logic [31:0] trans_arr_in [grid_bounds-1 : 0];
output logic [31:0] trans_arr_out [(grid_bounds << 1) - 1 : 0]; 

// Intermediate connections between grid of mux_reg
logic [31:0] busR [(grid_bounds - 1) : 0][(grid_bounds - 1) : 0];
logic [31:0] busU [(grid_bounds - 1) : 0][(grid_bounds - 1) : 0];
logic [31:0] busOut [(grid_bounds - 1) : 0][(grid_bounds - 1) : 0];
genvar i, j;

// Generating parametrized  mux_reg grid
generate
    for (i = 0; i < grid_bounds; i++) begin : R
        for (j = 0; j < grid_bounds; j++) begin : C
            mux_reg #(32) mux_reg_inst (.clk, .rst, .ld, .sel(sh_x), .busR(busR[i][j]), .busU(busU[i][j]), .regOut(busOut[i][j]));
        end
    end
endgenerate

// Grid Interconnections for right and upward shift 
always_comb 
begin
    for (int i = 0; i < grid_bounds; i++) begin 
        for (int j = 0; j < grid_bounds; j++) begin 
            if (i != (grid_bounds-1)) 
                busU[i][j] = busOut[i+1][j];
            else if (i == (grid_bounds-1) && j == 0)
                busU[i][j] = trans_arr_in[i];
            else
                busU[i][j] = trans_arr_in[i-j];
            if (j == 0)
                busR[i][j] = trans_arr_in[i];
            else
                busR[i][j] = busOut[i][j-1]; 
        end
    end
end

// Generating grid outputs (row)
always_comb
begin
    for (int i = 0; i < grid_bounds ; i++) begin
        trans_arr_out[i] = busOut[0][i];
    end
end

// Generating grid outputs (column) 
 always_comb
 begin
    for (int i = grid_bounds; i < (grid_bounds << 1); i++) begin
         trans_arr_out[i] = busOut[i-grid_bounds][grid_bounds-1];
    end
 end

endmodule
