`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:  NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan
//
// Create Date: 01/21/2026 02:51:19 PM
// Design Name: 
// Module Name: HT_8x8_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.0 1 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

// 8x8 Hadamard data-path controller
module HT_8x8_controller (clk, rst, start, stop, rst_sync, sh_g, row_select, col_select, m_sel, lds, ld_sr, ld_sh, s_r, sh_amt, valid, ready, done, done_satd4_sum, done_satd8_sum);
input   logic clk, rst, start, stop, valid, done;
output logic rst_sync, sh_g, m_sel, lds, ld_sr, ld_sh, s_r, ready;
output logic [1:0] sh_amt;
output logic [7:0] row_select, col_select;
output logic done_satd4_sum, done_satd8_sum;

import fsm_states::*;
states current_state, next_state, prev_state;

// intermediate logic
logic [2:0] count_1, count_2;
logic sh_g_toggle_en, sh_g_m_sel_toggle_en;
logic t_sh_g, t_m_sel, s_done;
logic [2:0] addr, prev_addr;

// Helper module (row/column) select logic
pipe_select_logic psl(.addr, .row_select, .col_select);

// State Update Logic
always_ff @(posedge clk or negedge rst) begin
    if (!rst)
        current_state <= idle; 
    else if (stop)
        current_state <= idle;
    else
        current_state <= next_state;
end

// Store previous state
always_ff @(posedge clk or negedge rst) begin
        if (!rst)
            prev_state <= idle;
        else
            prev_state <= current_state;
end

// Sender-Receiver handshake
always_ff @(posedge clk or negedge rst) begin
     if (!rst)
         ready <= 1'b1;
     else if ((next_state == wait_ready) || (current_state == wait_1 && count_1 == 6)) 
         ready  <= 1'b1;
     else if ((current_state == wait_2 && count_2 == 5))
         ready  <= 1'b1;
     else
         ready  <= 1'b0; 
end

// Prevent FSM glitch logic
assign sh_g_toggle_en = (current_state == wait_1) && (count_1 == 7) ? 1'b1 : 1'b0;
assign sh_g_m_sel_toggle_en = (current_state == setup_2) && (prev_state != current_state);

// FSM internal state computations 
always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
        {t_sh_g, t_m_sel, prev_addr, count_1, count_2, sh_amt, s_done} <= 'h0;
    end
    else begin
        count_1    <= (current_state == wait_1) ? (count_1 + 1) : 0;
        count_2    <= (current_state == wait_2) ? (count_2 + 1) : 0;
        prev_addr <= addr;
        case (current_state) 
            idle:           begin
                                t_sh_g      <=  '0;
                                t_m_sel    <=  '0;  
                                s_done      <=  '0;
                              end
            wait_1:      if (sh_g_toggle_en)
                                  t_sh_g <= ~t_sh_g;
            setup_2:    if (sh_g_m_sel_toggle_en) begin
                                        t_sh_g   <= ~t_sh_g;
                                        t_m_sel <= ~t_m_sel; 
                             end
             norm_satd: begin
                                        sh_amt <= 2'd2;
                                        s_done <= 1'b1;
                                end
             wait_2:    if (s_done && count_2 == 1)
                                s_done <= 0;
             default: ; // do nothing
        endcase
    end
end

// FSM state outputs
always_comb begin

    {addr, sh_g, m_sel, lds, ld_sr, ld_sh, s_r, done_satd8_sum, rst_sync} = 'h001;
    
    done_satd4_sum = done;
    
    case (current_state) 
        idle:                begin 
                                    if (start)
                                        next_state   =  wait_ready;
                                    else
                                        next_state   =  current_state;
                                    rst_sync = 1'b0;
                               end
        wait_ready:     begin
                                    if (valid && ready) begin
                                        addr = 4'd0; 
                                        next_state = wait_1;
                                    end
                                    else
                                        next_state = current_state;
                               end
        wait_1:            begin
                                     addr = (count_1 != 7) ? prev_addr + 1 :  prev_addr;
                                     if (count_1 == 7) begin
                                        lds    = 1'b1;
                                        sh_g = ~t_sh_g;
                                        next_state = compute_satd;  
                                     end
                                     else
                                        next_state = current_state; 
                                 end
        compute_satd:  begin
                                        lds     = 1'b1;
                                        sh_g  = t_sh_g;
                                        ld_sr  = 1'b1;
                                        addr   = prev_addr;
                                        next_state = wait_2;
                                  end
        wait_2:              begin
                                        lds     = 1'b1;
                                        sh_g  = t_sh_g;
                                        m_sel = t_m_sel;
                                        ld_sr = 1'b1;
                                        addr   = prev_addr; 
                                        if (count_2 == 0 && s_done) 
                                            s_r = 1'b1;
                                        if (count_2 == 1 && s_done)
                                            done_satd8_sum = 1'b1;
                                        if (count_2 == 5) 
                                          next_state = setup_2;  
                                        else
                                          next_state = current_state;   
                                  end 
        setup_2:            begin
                                        lds    = 1'b1;       
                                        sh_g = ~t_sh_g;
                                        m_sel = ~t_m_sel;
                                        ld_sr = 1'b1;  
                                        rst_sync = 1'b0;
                                        addr  = prev_addr;                   
                                        next_state =  norm_satd;
                                  end
        norm_satd:        begin
                                        lds    = 1'b1;  
                                        sh_g = t_sh_g;
                                        m_sel = t_m_sel;
                                        ld_sr = 1'b1;
                                        ld_sh = 1'b1;
                                        addr  = prev_addr;   
                                        next_state = wait_2;
                                  end
        default:             next_state = current_state;    
    endcase
end

endmodule
