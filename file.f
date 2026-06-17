-incdir ./sv
-incdir ./tb
-incdir ./rtl

./sv/hadamard_8x8_interface.sv
./sv/hadamard_8x8_pkg.sv

./rtl/fsm_states.sv
./rtl/transform_1d.sv
./rtl/OneDTransform.sv
./rtl/buff_reg.sv
./rtl/sync_buff.sv
./rtl/shift_DFF.sv
./rtl/shift_array.sv
./rtl/mux_reg.sv
./rtl/pipe_arr_unit.sv
./rtl/pipe_select_logic.sv
./rtl/pipe_grid_8x8.sv
./rtl/HT_4x4.sv
./rtl/HT_4x4_controller.sv
./rtl/HT_4x4_top.sv
./rtl/HT_8x8.sv
./rtl/HT_8x8_controller.sv
./rtl/HT_8x8_top.sv


./tb/hadamard_8x8_testlib.sv
./tb/tb_top.sv

+UVM_VERBOSITY=UVM_LOW