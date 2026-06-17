class hadamard_8x8_coverage extends uvm_subscriber #(hadamard_8x8_pkt);
    `uvm_component_utils(hadamard_8x8_coverage)

    hadamard_8x8_pkt pkt_h;

    covergroup hadamard_cov;

    coverpoint pkt_h.resd_inputs[0] {
        bins neg[20] = {[-20800:-1]};
        bins pos[20] = {[1:20800]};
    }

    coverpoint pkt_h.resd_inputs[7] {
        bins neg[20] = {[-20800:-1]};
        bins pos[20] = {[1:20800]};
    }

    // Check extreme values across array
    coverpoint pkt_h.resd_inputs.sum() {
        bins low_sum  = {[-102400:-10000]};
        bins mid_sum  = {[-9999:9999]};
        bins high_sum = {[10000:102400]};
    }

    // coverpoint pkt_h.satd_8_sum {
    //     bins zero      = {0};
    //     bins small[]    = {[1:50]};
    //     bins medium[]   = {[51:250]};
    //     bins large[]     = {[251:512]};
    //     bins overflow[]    = {[513:$]};
    // }

    coverpoint pkt_h.satd_8_sum {
        bins zero = {0};
        bins small_1[10] = {[1:500]};
        bins medium_1[10] = {[501:2500]};
        bins large_1[10] = {[2501:5120]};
        bins ex_large_1[40] = {[5121:45000]};
    }

    coverpoint pkt_h.satd_4_sum {
        bins zero      = {0};
        bins small_[10]    = {[1:500]};
        bins medium_[10]   = {[501:2500]};
        bins large_[10]     = {[2501:5120]};
        bins ex_large_[40]     = {[5121:45000]};
    }

    endgroup : hadamard_cov

    function new(string name = "hadamard_8x8_coverage", uvm_component parent);
        super.new(name, parent);
        hadamard_cov = new();
    endfunction

    virtual function void write(hadamard_8x8_pkt t);
        pkt_h = t;
        hadamard_cov.sample();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction : build_phase

endclass : hadamard_8x8_coverage