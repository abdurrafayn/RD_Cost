class hadamard_8x8_seq extends uvm_sequence#(hadamard_8x8_pkt);
    `uvm_object_utils(hadamard_8x8_seq)

    function new(string name="hadamard_8x8_seq");
        super.new(name);
    endfunction

     task pre_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.raise_objection(this, get_type_name());
      `uvm_info(get_type_name(), "raise objection", UVM_MEDIUM)
    end
  endtask : pre_body

  task post_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.drop_objection(this, get_type_name());
      `uvm_info(get_type_name(), "drop objection", UVM_MEDIUM)
    end

  endtask : post_body

endclass: hadamard_8x8_seq


// class simple_seq extends hadamard_8x8_seq;
//     `uvm_object_utils(simple_seq)

//     function new(string name="simple_seq");
//         super.new(name);
//     endfunction

//     virtual task body();
//         hadamard_8x8_pkt pkt;
//         repeat(320000) begin
//         pkt = hadamard_8x8_pkt::type_id::create("pkt");
//         start_item(pkt);
//         assert(pkt.randomize());
//         finish_item(pkt);
//         end
//     endtask


// endclass


/// directed sequence for specific test scenarios


class directed_seq extends hadamard_8x8_seq;
    `uvm_object_utils(directed_seq)

    // store all input sets as a queue of arrays
    int input_data [$][];

    function new(string name = "directed_seq");
        super.new(name);
    endfunction

    function void init_data();
        // Set 1
        input_data.push_back('{-39, -43, -42, -76, -51, -48, -59, -57});
        input_data.push_back('{-84, -84, -82, -84, -84, -81, -82, -84});
        input_data.push_back('{-90, -87, -85, -86, -86, -85, -87, -90});
        input_data.push_back('{-87, -108, -87, -85, -86, -86, -84, -85});
        input_data.push_back('{-88, -89, -88, -87, -87, -87, -88, -89});
        input_data.push_back('{-90, -89, -87, -88, -88, -88, -88, -87});
        input_data.push_back('{-78, -79, -78, -78, -80, -80, -76, -78});
        input_data.push_back('{-65, -66, -66, -67, -67, -68, -71, -69});
        // Set 2
        input_data.push_back('{-78, -72, -72, -96, -58, -77, -80, -80});
        input_data.push_back('{-88, -86, -86, -86, -86, -86, -87, -86});
        input_data.push_back('{-89, -108, -83, -83, -83, -83, -82, -83});
        input_data.push_back('{-84, -85, -84, -85, -86, -86, -86, -85});
        input_data.push_back('{-88, -87, -89, -87, -87, -87, -87, -87});
        input_data.push_back('{-89, -88, -87, -86, -85, -88, -88, -88});
        input_data.push_back('{-78, -78, -76, -77, -79, -79, -77, -77});
        input_data.push_back('{-69, -69, -69, -70, -70, -67, -68, -70});
        // Set 3
        input_data.push_back('{-80, -80, -70, -79, -80, -80, -79, -96});
        input_data.push_back('{-86, -89, -88, -87, -87, -86, -88, -86});
        input_data.push_back('{-82, -84, -83, -82, -83, -84, -83, -81});
        input_data.push_back('{-84, -84, -85, -84, -84, -85, -85, -86});
        input_data.push_back('{-87, -88, -88, -87, -86, -88, -87, -89});
        input_data.push_back('{-87, -87, -85, -86, -85, -86, -85, -86});
        input_data.push_back('{-78, -80, -79, -79, -79, -80, -79, -78});
        input_data.push_back('{-68, -69, -70, -71, -69, -70, -70, -71});
        // Set 4
        input_data.push_back('{-79, -79, -73, -118, -58, -46, -63, -51});
        input_data.push_back('{-79, -79, -80, -79,  -80, -81, -80, -81});
        input_data.push_back('{-83, -82, -83, -84,  -84, -82, -85, -84});
        input_data.push_back('{-85, -85, -86, -85,  -82, -83, -85, -84});
        input_data.push_back('{-86, -85, -85, -85,  -86, -87, -88, -88});
        input_data.push_back('{-89, -86, -86, -87,  -89, -87, -87, -88});
        input_data.push_back('{-80, -79, -81, -83,  -80, -80, -81, -83});
        input_data.push_back('{-78, -82, -84, -84,  -88, -86, -84, -86});
    endfunction

    task body();
        hadamard_8x8_pkt pkt;
        init_data();

        foreach(input_data[i]) begin
            pkt = hadamard_8x8_pkt::type_id::create($sformatf("pkt_%0d", i));
            start_item(pkt);
            // assign exact values — no randomization
            foreach(pkt.resd_inputs[j])
                pkt.resd_inputs[j] = input_data[i][j];
            finish_item(pkt);
            `uvm_info("DIR_SEQ",
                $sformatf("Sending row %0d: [ %0d %0d %0d %0d %0d %0d %0d %0d ]",
                    i,
                    pkt.resd_inputs[0], pkt.resd_inputs[1],
                    pkt.resd_inputs[2], pkt.resd_inputs[3],
                    pkt.resd_inputs[4], pkt.resd_inputs[5],
                    pkt.resd_inputs[6], pkt.resd_inputs[7]),
                UVM_LOW)
        end
    endtask : body

endclass : directed_seq

/// zero sequence


class zero_seq extends hadamard_8x8_seq;
    `uvm_object_utils(zero_seq)

    function new(string name = "zero_seq");
        super.new(name);
    endfunction

    task body();
        hadamard_8x8_pkt pkt;

        `uvm_info(get_type_name(), "Sending all-zero input packet", UVM_LOW)
        repeat(8) begin 
        pkt = hadamard_8x8_pkt::type_id::create("pkt");
        start_item(pkt);
        pkt.resd_inputs = '{default:0}; // all inputs set to zero
        finish_item(pkt);
        end
    endtask : body
endclass : zero_seq


// error handling


class error_seq extends hadamard_8x8_seq;
    `uvm_object_utils(error_seq)

    function new(string name = "error_seq");
        super.new(name);
    endfunction

    task body();
        hadamard_8x8_pkt pkt;
        `uvm_info(get_type_name(), "Sending out-of-range input packet", UVM_LOW)

        repeat (1000000) begin
             pkt = hadamard_8x8_pkt::type_id::create("pkt");
             start_item(pkt);
        assert(pkt.randomize() with {
    foreach(resd_inputs[i])
        resd_inputs[i] inside {[-208000:-1], [0:208000]};
});
        finish_item(pkt);
        end
    endtask : body
endclass : error_seq


// random full sequence with a large number of transactions

class random_full_seq extends hadamard_8x8_seq;
    `uvm_object_utils(random_full_seq)

    function new(string name = "random_full_seq");
        super.new(name);
    endfunction

    task body();
        hadamard_8x8_pkt pkt;
        repeat(800000) begin
            pkt = hadamard_8x8_pkt::type_id::create("pkt");
            start_item(pkt);
            assert(pkt.randomize());
            finish_item(pkt);
        end
    endtask : body
endclass : random_full_seq


// combining all sequence to regression test

class regression_seq extends hadamard_8x8_seq;
    `uvm_object_utils(regression_seq)

    function new(string name = "regression_seq");
        super.new(name);
    endfunction

    task body();
        directed_seq dir_seq;
        zero_seq z_seq;
        error_seq e_seq;
        random_full_seq r_seq;

        dir_seq = directed_seq::type_id::create("dir_seq");
        z_seq = zero_seq::type_id::create("z_seq");
        e_seq = error_seq::type_id::create("e_seq");
        r_seq = random_full_seq::type_id::create("r_seq");

        // execute sequences in order
        
        `uvm_do(dir_seq)
        `uvm_do(z_seq)
        `uvm_do(e_seq)
        `uvm_do(r_seq)

        // dir_seq.start(this);
        // z_seq.start(this);
        // e_seq.start(this);
        // r_seq.start(this);
    endtask : body
endclass : regression_seq