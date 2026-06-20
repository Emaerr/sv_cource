vlib work
vmap work work

# 2. Компиляция исходных файлов (обратите внимание на флаг -sv для SystemVerilog)
vlog -sv -work work ../seq_logic.sv
vlog -sv -work work ../tb_seq_logic.sv

# 3. Запуск симуляции (Top-level модуль - это testbench)
# Флаг -voptargs="+acc" нужен, чтобы вы могли видеть все внутренние сигналы в волнах
vsim -voptargs="+acc" tb_seq_logic

# 4. Добавление сигналов на временную диаграмму (Waveform)
add wave -group "Input" -radix binary  clk
add wave -group "Input" -radix binary  a
add wave -group "Input" -radix binary  b
add wave -group "Input" -radix binary  c
add wave -group "Input" -radix binary  d
add wave -group "Output" -radix binary y

# 5. Запуск симуляции до конца (пока не сработает $stop в testbench'е)
run -all

# 6. Автоматическое масштабирование окна Waveform, чтобы видеть все сигналы целиком
wave zoom full