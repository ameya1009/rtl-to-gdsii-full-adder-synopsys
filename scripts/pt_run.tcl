# PrimeTime (PT) Static Timing Analysis Script
# Target: full_adder

# 1. Setup Library
# set target_library "typical.db"
# set link_library "* $target_library"

# 2. Read Netlist and Parasitics
# read_verilog ../results/full_adder_pr.v
# current_design full_adder
# read_parasitics ../results/full_adder.spef

# 3. Apply Constraints
# read_sdc ../scripts/full_adder_syn.sdc

# 4. Analyze Timing
update_timing

# Setup Timing Report
report_timing -delay_type max -nworst 10 -max_paths 10 > ../reports/pt_setup_timing.rpt

# Hold Timing Report
report_timing -delay_type min -nworst 10 -max_paths 10 > ../reports/pt_hold_timing.rpt

exit
