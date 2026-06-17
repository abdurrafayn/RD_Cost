class hadamard_8x8_agent extends uvm_agent;
    `uvm_component_utils(hadamard_8x8_agent)

// declaring the driver, sequencer and monitor instances

    hadamard_8x8_driver driver;
    hadamard_8x8_sequencer sequencer;
    hadamard_8x8_monitor monitor;
    hadamard_8x8_coverage coverage;
    
    
    // constructor

    function new (string name="hadamard_8x8_agent", uvm_component parent);
        super.new(name, parent);

    endfunction

    // build_phase to create instnaces of driver, seq, mon

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        driver = hadamard_8x8_driver::type_id::create("driver", this);
        sequencer = hadamard_8x8_sequencer::type_id::create("sequencer", this);
        monitor = hadamard_8x8_monitor::type_id::create("monitor", this);
        coverage = hadamard_8x8_coverage::type_id::create("coverage", this);
    endfunction : build_phase

    // connect phase

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        driver.seq_item_port.connect(sequencer.seq_item_export);
        monitor.ap.connect(coverage.analysis_export);
    endfunction : connect_phase


endclass