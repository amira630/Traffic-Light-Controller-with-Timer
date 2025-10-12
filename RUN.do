vlib work
vlog Traffic_Light_Controller.v Traffic_Light_Controller_tb.v
vsim -voptargs=+acc work.Traffic_Light_Controller_tb
add wave *
add wave -position insertpoint  \
sim:/Traffic_Light_Controller_tb/DUT/timer \
sim:/Traffic_Light_Controller_tb/DUT/current_state \
sim:/Traffic_Light_Controller_tb/DUT/next_state
run -all