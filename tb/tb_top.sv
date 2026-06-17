`timescale 1ns / 1ps

import uvm_pkg::*;
`include "uvm_macros.svh"
import hadamard_8x8_pkg::*;

module tb_top;
//`include "hadamard_8x8_testlib.sv"


bit clk, rst_n;

// clock

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// reset

initial begin
    rst_n = 0;
    #6 rst_n = 1;
end

hadamard_8x8_interface vif(.clk(clk), .reset(rst_n));

// DUT instantiation

HT_8x8_top dut (.clk(vif.clk), 
            .rst(vif.reset), 
            .start(vif.start), 
            .stop(vif.stop), 
            .resd_inputs(vif.resd_inputs), 
            .satd4_sum(vif.satd_4_sum), 
            .satd8_sum(vif.satd_8_sum), 
            .done_satd4(vif.done4), 
            .done_satd8(vif.done8)
            );

initial begin
    uvm_config_db#(virtual hadamard_8x8_interface)::set(null, "*", "vif", vif);
    run_test("regression_test");
end


endmodule : tb_top
