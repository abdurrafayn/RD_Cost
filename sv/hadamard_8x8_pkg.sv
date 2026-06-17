

package hadamard_8x8_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    `include "sv/hadamard_8x8_pkt.sv"
    `include "sv/hadamard_8x8_driver.sv"
    `include "sv/hadamard_8x8_monitor.sv"
    `include "sv/hadamard_8x8_coverage.sv"
    `include "sv/hadamard_8x8_sequencer.sv"
    `include "sv/hadamard_8x8_seqs.sv"
    `include "sv/hadamard_8x8_agent.sv"
    `include "sv/hadamard_8x8_scoreboard.sv"
    `include "sv/hadamard_8x8_env.sv"


endpackage : hadamard_8x8_pkg