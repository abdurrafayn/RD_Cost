class hadamard_8x8_monitor extends uvm_monitor;
    `uvm_component_utils(hadamard_8x8_monitor)

    virtual hadamard_8x8_interface vif;

    uvm_analysis_port#(hadamard_8x8_pkt) ap;

    hadamard_8x8_pkt input_q[$];

    // constructor 

    function new(string name="hadamard_8x8_monitor", uvm_component parent);
        super.new(name, parent);

    endfunction


    // build phase to get virtual interface handle from config database


    virtual function void build_phase(uvm_phase phase);

        super.build_phase(phase);
        ap = new("ap", this);
        if(!uvm_config_db#(virtual hadamard_8x8_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Virtual interface in monitor not found")
        end
    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);

    hadamard_8x8_pkt pkt;
    wait(vif.reset == 1'b1);


    forever begin
        @(posedge vif.clk);

        if(vif.start) begin
            pkt = hadamard_8x8_pkt::type_id::create("pkt");

            pkt.resd_inputs[0] = vif.resd_inputs[0];
            pkt.resd_inputs[7] = vif.resd_inputs[7];

            input_q.push_back(pkt);
        end
        
        if(vif.done4) begin
            pkt = hadamard_8x8_pkt::type_id::create("pkt");
            pkt.satd_4_sum = vif.satd_4_sum;
            `uvm_info(get_type_name(), 
                $sformatf("4x4 done — satd_4_sum: %0d", pkt.satd_4_sum), 
                UVM_LOW)
        end

        if(vif.done8) begin
            pkt = hadamard_8x8_pkt::type_id::create("pkt");

            pkt = input_q.pop_front();

            // foreach(pkt.y_output[i]) begin
            //     pkt.y_output[i] = vif.y_output[i];
            // end
            pkt.satd_8_sum = vif.satd_8_sum;

            `uvm_info(get_type_name(), 
                $sformatf("8x8 done - satd_8_sum: %0d", pkt.satd_8_sum), 
                UVM_LOW)

            // `uvm_info(get_type_name(), 
            //     $sformatf("8x8 done - y_output: \n\n [  %h %h %h %h %h %h %h %h ]", 
            //              pkt.y_output[0], pkt.y_output[1], 
            //              pkt.y_output[2], pkt.y_output[3], 
            //              pkt.y_output[4], pkt.y_output[5], 
            //              pkt.y_output[6], pkt.y_output[7]), 
            //     UVM_LOW)
                ap.write(pkt);
        end
    end

    endtask

endclass : hadamard_8x8_monitor


    // logic done4, done8;
    // logic [31:0] satd_8_sum;
    // logic [31:0] satd_4_sum;
    // logic [31:0] y_output [8];