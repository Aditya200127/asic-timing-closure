read_liberty demo.lib
read_verilog build/netlist.v
link_design pipelined_alu
read_sdc constraints.sdc

report_checks -path_delay min_max -format full_clock -fields {slew cap input_pins} -digits 3 > build/reports/timing.rpt
report_clock_skew  > build/reports/clock_skew.rpt
report_tns         > build/reports/tns.rpt
report_wns         > build/reports/wns.rpt
