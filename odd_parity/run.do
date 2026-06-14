vlib work
vlog odd_parity_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all

