vlib work
vmap work work

# Компилируем все файлы
vlog -sv ../timing_circuit.sv
vlog -sv ../led_controller.sv
vlog -sv ../my_pll.sv
vlog -sv ../top.sv
vlog -sv ../top_tb.sv

# Запускаем симуляцию
vsim -gui work.top_tb

#add wave -divider "Testbench Inputs/Outputs"
add wave -radix hexadecimal /top_tb/*

add wave -divider "DUT (Top Module)"
add wave -radix hexadecimal /top_tb/uut/*

add wave -divider "Timing Control"
add wave /top_tb/uut/clk_work
add wave /top_tb/uut/fsm_enable

add wave -divider "LED Controller Internals"
add wave /top_tb/uut/u_led/state
add wave /top_tb/uut/u_led/started

add wave -divider "Output"
add wave /top_tb/LED

# Запускаем симуляцию
run 5000ns
wave zoom full