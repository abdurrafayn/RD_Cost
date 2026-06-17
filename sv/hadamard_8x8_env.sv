class hadamard_8x8_env extends uvm_env;
    `uvm_component_utils(hadamard_8x8_env)

    hadamard_8x8_agent agent;
    hadamard_8x8_scoreboard scoreboard;

    function new(string name="hadamard_8x8_env", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agent = hadamard_8x8_agent::type_id::create("agent", this);
        scoreboard = hadamard_8x8_scoreboard::type_id::create("scoreboard", this);

    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        agent.monitor.ap.connect(scoreboard.analysis_export);   
    endfunction : connect_phase

endclass : hadamard_8x8_env