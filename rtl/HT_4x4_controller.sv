`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 12/12/2025 11:21:48 AM
// Design Name: 
// Module Name: HT_4x4_controller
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

// FSM based controller for a 4x4 hadamard transform datapath
// Controller Output  States
//typedef enum logic [2:0] {idle, setup_1, wait_1, compute_satd, wait_2, setup_2, norm_satd} state_t;
module HT_4x4_controller (clk, rst, ldw, ldx, ldy, ldc, ld_sat, ld_satn, sh_x, xmux, sh_r, start, stop, done, rst_sat, sh_amt, valid);
input logic clk, rst;
input logic start, stop;
output logic ldw, ldx, ldy, ldc;
output logic ld_sat, ld_satn;
output logic sh_x, xmux, sh_r;
output logic done, rst_sat, valid;
output logic [1:0] sh_amt;

import fsm_states::*;

// Intermediate logic
logic sh_x_toggle_en, sh_x_xmux_toggle_en;
logic s_xmux, s_sh_x, s_done;
logic [1:0] count_1, count_2;
states current_state, next_state, prev_state;

// State Update Logic
always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        current_state <= idle; 
    else if (stop)
        current_state <= idle;
    else
        current_state <= next_state;
end

// Prevent FSM glitch logic
always_ff @(posedge clk or negedge rst) begin
        if (!rst)
            prev_state <= idle;
        else
            prev_state <= current_state;
end

assign sh_x_toggle_en = (current_state == compute_satd) && (prev_state != compute_satd) ? 1'b1 : 1'b0;
assign sh_x_xmux_toggle_en = (current_state == setup_2) && (prev_state != setup_2) ? 1'b1 : 1'b0;

// Counter reset logic with default signal values
always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
        {count_1, count_2, s_xmux, s_sh_x, s_done, sh_amt} <= '0;
    end
    else begin
        count_1 <= (current_state == wait_1) ? (count_1 + 1) : 0;
        count_2 <= (current_state == wait_2) ? (count_2 + 1) : 0;
        sh_amt  <= 'h0;
        case (current_state)
            idle: begin
                            s_xmux  <= '0;
                            s_sh_x    <=  '0;  
                            s_done    <=  '0;
                    end
            compute_satd: 
                                    if (sh_x_toggle_en)
                                        s_sh_x <= ~s_sh_x;
            norm_satd: begin     
                                      s_done <= 1'b1;    
                                      sh_amt <= 2'd1;
                              end
            setup_2:            
                            if (sh_x_xmux_toggle_en) begin
                                  s_xmux  <= ~s_xmux;
                                  s_sh_x    <=  ~s_sh_x;  
                             end
            wait_2: begin
                                if (s_done && count_2 == 1)
                                    s_done <= 0;
                         end
            default: ;
                        // Hold Previous values
        endcase
    end 
end

// Combinational part of FSM (state update + control logic)
always_comb begin

    // Setting output signals in all paths
    {valid, ldw, ldx, ldy, ldc, ld_sat, ld_satn, sh_x, xmux, sh_r, done, rst_sat} = 12'h001;
    case (current_state)
        idle: begin               
                        rst_sat = 1'b0;      
                        if (start)
                            next_state = setup_1;
                        else
                            next_state = current_state;
                end
         setup_1: begin
                                  ldw = 1'b1;
                                  next_state = wait_1;
                      end
         wait_1:  begin
                                  ldw = 1'b1;
                                  ldx  = 1'b1;
                                  if (count_1 != 3)
                                    next_state = wait_1;
                                  else 
                                    next_state = compute_satd;
                      end
         compute_satd: begin
                                     ldw = 1'b1;
                                     ldx  = 1'b1;
                                     ldy  = 1'b1;
                                     ldc  = 1'b1;
                                     valid = 1'b1;
                                     sh_x  = ~s_sh_x;
                                     next_state = wait_2;
                                end
         wait_2: begin
                                     sh_x  = s_sh_x;
                                     xmux = s_xmux;
                                     ldw = 1'b1;
                                     ldx  = 1'b1;
                                     ldy  = 1'b1;
                                     ldc  = 1'b1;
                                     ld_sat = 1'b1;
                                     if ((count_2 == 0) && (s_done)) begin
                                        sh_r   =  1'b1;
                                     end
                                     if (count_2 == 1 && s_done) begin
                                        done = 1'b1;
                                        next_state = setup_2;
                                     end
                                     else if (count_2 == 2) 
                                        next_state = setup_2;
                                     else
                                        next_state = wait_2;   
                     end
         setup_2: begin
                                     sh_x   = ~s_sh_x;
                                     xmux = ~s_xmux;
                                     ldw    = 1'b1;
                                     ldx     = 1'b1;
                                     ldy     = 1'b1;
                                     ld_sat = 1'b1;
                                     rst_sat = 1'b0;
                                     ldc      = 1'b1;
                                     next_state = norm_satd;
                      end
         norm_satd: begin
                                     sh_x = s_sh_x;
                                     xmux = s_xmux;
                                     ldw = 1'b1;
                                     ldx  = 1'b1;
                                     ldy  = 1'b1;
                                     ld_sat = 1'b1;
                                     ld_satn = 1'b1;
                                     ldc      = 1'b1;
                                     next_state = wait_2;
                            end
            default: begin
                                    next_state = current_state;
                         end
    endcase
end
endmodule
