vlib work
vlog Clk_Div.v Clk_Div_tb.v
vsim -voptargs=+acc work.Clk_Div_tb
add wave *
add wave -position insertpoint  \
sim:/Clk_Div_tb/DUT/counter
run -all