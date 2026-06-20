vlib work

vlog -sv ../old_data_rom.sv
vlog -sv ../tb_old_data_rom.sv

vsim -voptargs="+acc" work.tb_old_data_rom

add wave -radix hex -group "Clock" /tb_old_data_rom/clk
add wave -radix hex -group "ROM Read Port" /tb_old_data_rom/re /tb_old_data_rom/addr /tb_old_data_rom/dout

run -all
view wave