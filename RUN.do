vlib work
vlog Traffic_Light_Controller.v Traffic_Light_Controller_tb.v
vsim -voptargs=+acc work.Traffic_Light_Controller_tb
add wave *
run -all