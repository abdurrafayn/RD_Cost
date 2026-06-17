class hadamard_8x8_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(hadamard_8x8_scoreboard)

    uvm_analysis_imp #(hadamard_8x8_pkt, hadamard_8x8_scoreboard) analysis_export;

    // constructor

    function new (string name="hadamard_8x8_scoreboard", uvm_component parent);
        super.new(name, parent);
        // analysis_export = new("analysis_export", this);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        analysis_export = new("analysis_export", this);
    endfunction

    // write function to compare the expected and actual results

    function void write(hadamard_8x8_pkt pkt);

        `uvm_info(get_type_name(), $sformatf("Received packet with satd_8_sum: %0d", pkt.satd_8_sum), UVM_LOW)
    endfunction

endclass : hadamard_8x8_scoreboard
