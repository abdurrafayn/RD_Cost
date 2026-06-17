// `timescale 1ns / 1ps

// interface hadamard_8x8_interface (input bit clk, input bit reset);

//     // input signals

//     logic [31:0] resd_inputs [8];
//     logic start, stop;

//     // output sgnals

//     logic done4, done8;
//     logic [31:0] satd_8_sum;
//     logic [31:0] satd_4_sum;
//     logic [31:0] y_output [8];


// // assertions

// // assertion that data should come after start is asserted

// assert property (@(posedge clk) disable iff (reset) (start |-> ##[1:10] (resd_inputs[0] !== 32'bx)));

// // sum_8 output should be valid when done8 is high

// assert property (@(posedge clk) disable iff (reset) (done8 |-> ##1 (satd_8_sum !== 32'bx)));

// // sum_4 output should be valid when done4 is high

// assert property (@(posedge clk) disable iff (reset) (done4 |-> ##1 (satd_4_sum !== 32'bx)));



// endinterface : hadamard_8x8_interface



`timescale 1ns / 1ps
interface hadamard_8x8_interface (input bit clk, input bit reset);
    
    // input signals
    logic [31:0] resd_inputs [8];
    logic start, stop;
    
    // output signals
    logic done4, done8;
    logic [31:0] satd_8_sum;
    logic [31:0] satd_4_sum;
    logic [31:0] y_output [8];

    // assertion 1: after start, data should arrive within 10 cycles (no X)
    data_valid_after_start: assert property (
        @(posedge clk) disable iff (!reset)   
        (start |-> ##[1:10] (resd_inputs[0] !== 32'bx))
    ) else $fatal("Data not valid after start");

    // assertion 2: satd8_sum must be valid (non-X) when done8 is high
    satd8_valid_on_done: assert property (
        @(posedge clk) disable iff (!reset)
        (done8 |-> (satd_8_sum !== 32'bx))    
    ) else $fatal("satd8_sum is X when done8 high");

    // assertion 3: satd4_sum must be valid (non-X) when done4 is high
    satd4_valid_on_done: assert property (
        @(posedge clk) disable iff (!reset)
        (done4 |-> (satd_4_sum !== 32'bx))
        ) else $fatal("satd4_sum is X when done4 high");

endinterface : hadamard_8x8_interface

// ALina 
// 5170 files
// 355 training pairs


// A rafay
// 9659 files
// 5837 training pairs

