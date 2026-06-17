`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 01/12/2026 02:43:31 PM
// Design Name: 
// Module Name: pipe_grid_8x8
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

// Pipeline grid of 8x8 registers with AND-OR based select and data transfer logic 
module pipe_grid_8x8 (clk, rst, sh_x, row_select, col_select, pipe_in, pipe_out);
     input logic clk, rst, sh_x;
     input logic [31:0] pipe_in [7:0];
     input logic [7:0] row_select, col_select;
     output logic [31:0] pipe_out [15:0];
          
     logic [31:0] busR [7 : 0][7 : 0];
     logic [31:0] busU [7 : 0][7 : 0];
     logic [31:0] busOut [7 : 0][7 : 0];
     
     genvar i, j;
     localparam grid_bounds = 8;
     
     generate
        for (i = 0; i < 8; i++) begin : R
            for (j = 0; j < 8; j++) begin : C    
                 pipe_arr_unit p_arr (clk, rst, sh_x, row_select[i], col_select[j], busR[i][j], busU[i][j], busOut[i][j]);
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
                    busU[i][j] = pipe_in[i];
                else
                    busU[i][j] = pipe_in[i-j];
                if (j == 0)
                    busR[i][j] = pipe_in[i];
                else
                    busR[i][j] = busOut[i][j-1]; 
            end
        end
    end
       
    // Generating grid outputs (row)
    always_comb
    begin
        for (int i = 0; i < grid_bounds ; i++) begin
            pipe_out[i] = busOut[0][i];
        end
    end
    
    // Generating grid outputs (column) 
     always_comb
     begin
        for (int i = grid_bounds; i < (grid_bounds << 1); i++) begin
             pipe_out[i] = busOut[i-grid_bounds][grid_bounds-1];
        end
     end
     
endmodule
