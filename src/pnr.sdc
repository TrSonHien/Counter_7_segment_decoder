source src/common.sdc

set_clock_uncertainty -setup 1.0 [get_clocks clk]
set_clock_uncertainty -hold 0.5 [get_clocks clk]

set_max_transition 0.5 [current_design]
