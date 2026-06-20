// tb_register.sv
`timescale 1ns / 1ps

module tb_register;

  // Подключение к DUT
  logic       clk;
  logic       rst_n;
  logic [6:0] d;
  logic [6:0] q;

  register dut (.*);

  // Генератор тактового сигнала (период 10 нс)
  always #5 clk = ~clk;

  // Эталонная модель (поведение, идентичное DUT)
  logic [6:0] q_exp;
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q_exp <= 7'b0;
    else
      q_exp <= d;
  end

  // Непрерывная проверка с задержкой для избежания гонок
  always @(q, q_exp) begin
    #1;
    if (q !== q_exp) begin
      $error("[%0t] Ошибка: q = %b, ожидалось = %b", $time, q, q_exp);
    end
  end

  // Основной тестовый сценарий
  initial begin
    $display("=== Старт тестирования register ===");

    // Инициализация
    clk   = 0;
    rst_n = 1;
    d     = 7'b0;
    #20;  // удерживаем сброс 20 нс

    // Снимаем сброс
    rst_n = 0;
    @(posedge clk);  // ждём первый фронт после снятия сброса

    // Подаём несколько значений и проверяем захват
    d = 7'b0101010;
    @(posedge clk);
    d = 7'b1111000;
    @(posedge clk);
    d = 7'b0000111;
    @(posedge clk);

    // Проверка асинхронного сброса вне фронта clk
    @(negedge clk);  // уходим на низкий уровень clk
    rst_n = 1;
    @(posedge clk);              // даём время на асинхронный сброс
    if (q !== 7'b0)
      $error("[%0t] Сброс не сработал: q = %b", $time, q);
    else
      $display("[%0t] Асинхронный сброс проверен успешно", $time);

    rst_n = 0;
    
    @(posedge clk);
    d = 7'b1010101;
    @(posedge clk);

    // Ещё несколько значений
    d = 7'b1111111;
    @(posedge clk);
    d = 7'b0000000;
    @(posedge clk);

    #20;  // наблюдаем последнее состояние
    $display("=== Тестирование успешно завершено ===");
    $finish;
  end

  // Логирование для отладки (можно закомментировать)
  initial begin
    $monitor("[%0t] clk=%b rst_n=%b d=%b q=%b q_exp=%b",
             $time, clk, rst_n, d, q, q_exp);
  end

endmodule