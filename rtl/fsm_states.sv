`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NCDC (Nust Chip Design Centre)
// Engineer: Junaid Khan (RTL)
// 
// Create Date: 01/21/2026 05:48:37 PM
// Design Name: 
// Module Name: fsm_states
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

package fsm_states;
    // Controller Output  States
    typedef enum logic [2:0] {idle, wait_ready, setup_1, wait_1, compute_satd, wait_2, setup_2, norm_satd} states;
endpackage
