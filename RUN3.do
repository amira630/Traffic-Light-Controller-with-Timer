vlib work
vlog TOP.v full_tb.v
vsim -voptargs=+acc work.full_tb
add wave *
add wave -position insertpoint  \
sim:/full_tb/DUT/div_clk \
sim:/full_tb/DUT/traffic_light_inst/current_state \
sim:/full_tb/DUT/traffic_light_inst/next_state \
sim:/full_tb/DUT/traffic_light_inst/timer \
sim:/full_tb/check_out/North_expec \
sim:/full_tb/check_out/South_expec \
sim:/full_tb/check_out/East_expec \
sim:/full_tb/check_out/West_expec
run -all