# Timing Constraints for Clocked 4-bit Full Adder

# Define Clock (10ns period = 100MHz)
create_clock -name clk -period 10.0 [get_ports clk]

# Clock Uncertainty (Modeling clock jitter and skew)
set_clock_uncertainty 0.2 [get_clocks clk]

# Clock Transition (Slew rate)
set_clock_transition 0.1 [get_clocks clk]

# Input Delay (Relative to clock edge)
# Assuming 30% of the clock period is consumed by external logic
set_input_delay -max 3.0 -clock clk [get_ports A]
set_input_delay -max 3.0 -clock clk [get_ports B]
set_input_delay -max 3.0 -clock clk [get_ports Cin]

# Output Delay
# Assuming external logic needs 30% of the clock period for setup
set_output_delay -max 3.0 -clock clk [get_ports Sum]
set_output_delay -max 3.0 -clock clk [get_ports Cout]

# Driving Cell (Simulating previous stage driver)
set_driving_cell -lib_cell INVX1 [get_ports A]
set_driving_cell -lib_cell INVX1 [get_ports B]
set_driving_cell -lib_cell INVX1 [get_ports Cin]

# Output Load (Capacitance in pF)
set_load 0.05 [get_ports Sum]
set_load 0.05 [get_ports Cout]

# Design Rule Constraints
set_max_fanout 10 [current_design]
set_max_transition 1.5 [current_design]
