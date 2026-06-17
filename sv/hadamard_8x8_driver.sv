class hadamard_8x8_driver extends uvm_driver#(hadamard_8x8_pkt);

    `uvm_component_utils(hadamard_8x8_driver)

    // declare virtual interface handle
    virtual hadamard_8x8_interface vif;

    // constructor

    function new(string name="hadamard_8x8_driver", uvm_component parent);
        super.new(name, parent);
    endfunction


    // gettingh interface handle from config database and placing the get configuration in the build phase

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if(!uvm_config_db#(virtual hadamard_8x8_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal(get_type_name(), "virtual interface not found")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "Starting driver run phase \n", UVM_LOW)
        reset();
        forever begin
            seq_item_port.get_next_item(req);
            // driving logic
                drive();
            `uvm_info("DRIVER", 
                 $sformatf("Inputs: \n\n [  %d %d %d %d %d %d %d %d  ]",
                          req.resd_inputs[0], req.resd_inputs[1], req.resd_inputs[2], req.resd_inputs[3], req.resd_inputs[4], req.resd_inputs[5], req.resd_inputs[6], req.resd_inputs[7]), 
                 UVM_LOW)
            seq_item_port.item_done();
        end

    endtask : run_phase


    task reset();

        // reset logic

        vif.start = 0;
        vif.stop = 0;
        // foreach(vif.resd_inputs[i])
        //     vif.resd_inputs[i] = 0;
        //repeat(5) 
        // #1;
        // vif.start = 1;
        //@(posedge vif.clk);

    endtask : reset


    virtual task drive();

        //vif.start = 1;
        wait(vif.reset == 1'b1);
        // @(posedge vif.clk);
        #5;
        vif.start = 1;

        // @(posedge vif.clk);
        @(negedge vif.clk);

        foreach(req.resd_inputs[i]) begin
            vif.resd_inputs[i] = req.resd_inputs[i];
            // `uvm_info("DRV", $sformatf("Driving resd_inputs[%d]=%0d", i, vif.resd_inputs[i]), UVM_MEDIUM)

        //     `uvm_info("DRV",
        // $sformatf("Driving inputs: [ %0d %0d %0d %0d %0d %0d %0d %0d ]",
        //     $signed(vif.resd_inputs[0]), $signed(vif.resd_inputs[1]),
        //     $signed(vif.resd_inputs[2]), $signed(vif.resd_inputs[3]),
        //     $signed(vif.resd_inputs[4]), $signed(vif.resd_inputs[5]),
        //     $signed(vif.resd_inputs[6]), $signed(vif.resd_inputs[7])),
        // UVM_LOW)
        end
        //@(posedge vif.clk);
    endtask : drive


endclass : hadamard_8x8_driver

