import uvm_pkg::*;
`include "uvm_macros.svh"
import hadamard_8x8_pkg::*;

class base_test extends uvm_test;
    
    hadamard_8x8_env env;
    
    `uvm_component_utils(base_test)

    function new(string name="base_test", uvm_component parent);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        env = hadamard_8x8_env::type_id::create("env", this);
        `uvm_info(get_type_name(), "Build phase of test is being executed", UVM_HIGH);
    endfunction : build_phase

    function void start_of_simulation_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "Start of simulation phase is being executed", UVM_HIGH);
    endfunction : start_of_simulation_phase

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
    endfunction : end_of_elaboration_phase

    //   task run_phase (uvm_phase phase);
    //     uvm_objection obj;
    //     obj = phase.get_objection();
    //     obj.set_drain_time(this, 500ns);
    // endtask: run_phase
endclass : base_test


//////////////////// Simple test //////////////////


// class simple_test extends base_test;
//     `uvm_component_utils(simple_test)

//     function new(string name = "simple_test", uvm_component parent=null);
//         super.new(name, parent);
//     endfunction

//     function void build_phase(uvm_phase phase);
//         super.build_phase(phase);
//         `uvm_info(get_type_name(), "Build phase of simple test is being executed", UVM_HIGH);
//        //uvm_config_db#(uvm_object_wrapper)::set(this, "env.agent.sequencer", "default_sequence", simple_seq::type_id::get());

//     //uvm_config_db#(uvm_object_wrapper)::set(uvm_root::get(), "uvm_test_top.env.agent.sequencer", "default_sequence", simple_seq::type_id::get());
//     endfunction : build_phase

//     task run_phase(uvm_phase phase);
//         simple_seq seq;
//         phase.raise_objection(this);
//         phase.phase_done.set_drain_time(this, 500ns); 
//         seq = simple_seq::type_id::create("seq");
//         seq.start(env.agent.sequencer);

//         phase.drop_objection(this);
//     endtask : run_phase
// endclass


/////////////////////DIrected Test



class directed_test extends base_test;
    `uvm_component_utils(directed_test)

    function new(string name = "directed_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(), "Build phase of Directed test is being executed", UVM_HIGH);
       //uvm_config_db#(uvm_object_wrapper)::set(this, "env.agent.sequencer", "default_sequence", directed_test::type_id::get());

    //uvm_config_db#(uvm_object_wrapper)::set(uvm_root::get(), "uvm_test_top.env.agent.sequencer", "default_sequence", directed_test::type_id::get());
    endfunction : build_phase

    task run_phase(uvm_phase phase);
        directed_seq seq_n;
        phase.raise_objection(this);
        phase.phase_done.set_drain_time(this, 500ns); 
        seq_n = directed_seq::type_id::create("seq_n");
        seq_n.start(env.agent.sequencer);

        phase.drop_objection(this);
    endtask : run_phase
endclass
///////////////////////////////////////////////////////////////////////////////////////////////

class regression_test extends base_test;
    `uvm_component_utils(regression_test)

    function new(string name = "regression_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(), "Build phase of Regression test is being executed", UVM_HIGH);
       //uvm_config_db#(uvm_object_wrapper)::set(this, "env.agent.sequencer", "default_sequence", regression_test::type_id::get());

    //uvm_config_db#(uvm_object_wrapper)::set(uvm_root::get(), "uvm_test_top.env.agent.sequencer", "default_sequence", regression_test::type_id::get());
    endfunction : build_phase

    task run_phase(uvm_phase phase);
        regression_seq seq_n;
        phase.raise_objection(this);
        phase.phase_done.set_drain_time(this, 500ns); 
        seq_n = regression_seq::type_id::create("seq_n");
        seq_n.start(env.agent.sequencer);

        phase.drop_objection(this);
    endtask : run_phase
endclass    