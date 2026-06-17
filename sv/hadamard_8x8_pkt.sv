class hadamard_8x8_pkt extends uvm_sequence_item;

    rand int resd_inputs [8]; 
    bit start, stop;
    bit done;

    int satd_8_sum;
    int satd_4_sum;
    int y_output [8];

    `uvm_object_utils_begin(hadamard_8x8_pkt)
        `uvm_field_sarray_int(resd_inputs, UVM_ALL_ON)
        `uvm_field_int(start,      UVM_ALL_ON)
        `uvm_field_int(stop,       UVM_ALL_ON)
        `uvm_field_int(done,       UVM_ALL_ON)
        `uvm_field_int(satd_8_sum, UVM_ALL_ON)
        `uvm_field_int(satd_4_sum, UVM_ALL_ON)
        `uvm_field_sarray_int(y_output, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "hadamard_8x8_pkt");
        super.new(name);
        start = 0;
        stop = 0;
    endfunction

    constraint signed_values {
        foreach(resd_inputs[i]) {
            resd_inputs[i] inside {[-2080000:-1], [1:2080000]};  
        }
    }

endclass