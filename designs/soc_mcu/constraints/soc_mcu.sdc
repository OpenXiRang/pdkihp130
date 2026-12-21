# ihp-sg13g2 MPW baseline timing constraints (50.0 MHz)
create_clock -name clk -period 20.000 [get_ports clk]
set_clock_uncertainty 0.250 [get_clocks clk]
set_input_delay  2.000 -clock clk [all_inputs -no_clocks]
set_output_delay 2.000 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]
