create_clock -name clk -period 5.000 [get_ports clk]   ;# 200 MHz
set_input_delay  1.0 -clock clk [get_ports {vld_i a_i[*] b_i[*] op_i[*]}]
set_output_delay 1.0 -clock clk [get_ports {vld_o y_o[*]}]
set_clock_uncertainty 0.2 [get_clocks clk]
