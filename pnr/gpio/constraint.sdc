create_clock -name clk -period 12.5 [get_ports clk]
set non_clk [all_inputs -no_clocks]
set_input_delay 2.5 -clock clk $non_clk
set_output_delay 2.5 -clock clk [all_outputs]
