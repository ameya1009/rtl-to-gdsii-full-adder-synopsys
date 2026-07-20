# IC Compiler II (ICC2) Physical Design Script
# Target: full_adder

# 1. Setup and Create Design Library
# create_lib -technology <tech_file> -ref_libs <ref_libs> full_adder_lib
# read_verilog ../scripts/full_adder_syn.v
# read_sdc ../scripts/full_adder_syn.sdc

# 2. Floorplanning
# Initialize floorplan with a 0.7 utilization and square aspect ratio
initialize_floorplan -core_utilization 0.7 -shape R -aspect_ratio 1.0

# 3. Power Planning (PG mesh)
# create_power_plan_regions
# synthesize_fp_rail

# 4. Placement
place_opt

# 5. Clock Tree Synthesis (CTS)
clock_opt

# 6. Routing
route_auto
route_opt

# 7. Verification & Outputs
# signoff_drc
# signoff_lvs

write_gds ../results/full_adder.gds
# write_verilog ../results/full_adder_pr.v

exit
