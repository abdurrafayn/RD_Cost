`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 01/26/2026 11:27:22 AM
// Design Name: 
// Module Name: Pipe_Select_Logic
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

// ROM storing pre-defined pipe-line grid selections
module pipe_select_logic (addr, row_select, col_select);
    input logic [2:0] addr;
    output logic [7:0] row_select, col_select;
    
    // LUT storing 8 address entries for row/col select enables of  pipe_grid register arrays
    logic [15:0] lut_sel_rom [0:7] = {
        {8'b11111111, 8'b00000001},
        {8'b11111111, 8'b00000011},
        {8'b11111111, 8'b00000111},
        {8'b11111111, 8'b00001111},
        {8'b11111111, 8'b00011111},
        {8'b11111111, 8'b00111111},
        {8'b11111111, 8'b01111111},
        {8'b11111111, 8'b11111111}
   };
   
   always_comb begin
    case (addr) 
        3'd0: {row_select, col_select}   = lut_sel_rom[0];
        3'd1: {row_select, col_select}   = lut_sel_rom[1];
        3'd2: {row_select, col_select}   = lut_sel_rom[2];
        3'd3: {row_select, col_select}   = lut_sel_rom[3];       
        3'd4: {row_select, col_select}   = lut_sel_rom[4];
        3'd5: {row_select, col_select}   = lut_sel_rom[5];
        3'd6: {row_select, col_select}   = lut_sel_rom[6];
        3'd7: {row_select, col_select}   = lut_sel_rom[7];             
    endcase
   end
    
endmodule
