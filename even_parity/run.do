vlib work
vlog even_parity_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all

