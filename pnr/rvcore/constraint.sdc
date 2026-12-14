create_clock -name clk -period 20.0 [get_ports clk]
set non_clk [all_inputs -no_clocks]
set_input_delay 4.0 -clock clk $non_clk
set_output_delay 4.0 -clock clk [all_outputs]
