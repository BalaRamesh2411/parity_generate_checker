vlib work
vlog parity_gen_check_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all

