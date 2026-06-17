class hadamard_8x8_sequencer extends uvm_sequencer#(hadamard_8x8_pkt);
    `uvm_component_utils(hadamard_8x8_sequencer)

    function new(string name="hadamard_8x8_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void start_of_simulation_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "start of simulation", UVM_LOW)
    endfunction

endclass