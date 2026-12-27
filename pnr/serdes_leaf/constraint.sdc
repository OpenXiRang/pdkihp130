create_clock -name CLK -period 12.5 [get_ports CLK]
set non_clk [all_inputs -no_clocks]
set_input_delay 2.5 -clock CLK $non_clk
set_output_delay 2.5 -clock CLK [all_outputs]
