# run.do
vlib work
vmap work work

# Компилируем все файлы (clip, round, pipeline, tb)
vlog ../clip.sv ../round.sv ../pipeline_formula.sv ../tb_pipeline.sv

# Запускаем симуляцию
vsim -voptargs=+acc work.tb_pipeline

# Добавляем сигналы для просмотра
add wave -divider "Inputs"
add wave -hex i_a i_b i_c i_e i_valid i_clk i_rst_n
add wave -divider "Outputs"
add wave -hex o_q o_valid

# Запускаем на всё время
run -all
view wave