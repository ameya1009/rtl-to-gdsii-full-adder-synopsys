# Design Compiler (DC) Synthesis Script
# Target: full_adder

# 1. Setup Library Variables (Placeholders for generic TSMC 28nm or similar lib)
# set target_library "typical.db"
# set link_library "* $target_library"

# 2. Read RTL
analyze -format verilog {../rtl/full_adder.v}
elaborate full_adder

# 3. Apply Constraints
source ../constraints/full_adder.sdc

# 4. Synthesize
compile_ultra -no_autoungroup

# 5. Output Reports
report_area   > ../reports/synthesis_area.rpt
report_power  > ../reports/synthesis_power.rpt
report_timing > ../reports/synthesis_timing.rpt
report_qor    > ../reports/synthesis_qor.rpt

# 6. Write Outputs
write -format ddc -hierarchy -output full_adder.ddc
write -format verilog -hierarchy -output full_adder_syn.v
write_sdc full_adder_syn.sdc

exit
