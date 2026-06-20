`timescale 1ns/1ps

module top_tb;

    // Параметр для симуляции (уменьшенное значение вместо 220_000_000)
    parameter WORK_CLR_FREQ = 20;

    // Сигналы
    reg CLOCK_50;
    reg [1:0] KEY;           // KEY[0] – сброс, KEY[1] – старт
    wire [7:0] LED;

    // Генерация тактового сигнала 50 МГц (период 20 нс)
    initial begin
        CLOCK_50 = 0;
        forever #10 CLOCK_50 = ~CLOCK_50;
    end

    // Инстанциирование top модуля БЕЗ параметра (так как top не имеет WORK_CLR_FREQ)
    top uut (
        .CLOCK_50(CLOCK_50),
        .KEY(KEY),
        .LED(LED)
    );

    // ОБХОДНОЙ ПУТЬ: напрямую меняем параметр внутри timing_circuit
    defparam uut.u_timer.WORK_CLR_FREQ = WORK_CLR_FREQ;

    // Сценарий тестирования
    initial begin
        // Инициализация: обе кнопки не нажаты
        KEY = 2'b11;       // 11 – кнопки отжаты (активный 0)

        // 1. СБРОС: нажимаем KEY[0] (активный 0)
        $display("t = %0t: Сброс (KEY[0] = 0)", $time);
        KEY[0] = 1'b0;
        #30;               // Держим сброс 30 нс
        // При сбросе светодиоды должны быть 0
        if (LED != 8'b00000000)
            $display("Ошибка: LED не равны 0 при сбросе!");
        KEY[0] = 1'b1;     // Отпускаем сброс
        #20;

        // 2. ПЕРВИЧНЫЙ ЗАПУСК: нажимаем KEY[1] (активный 0)
        $display("t = %0t: Запуск ЦА (KEY[1] = 0)", $time);
        KEY[1] = 1'b0;
        #40;               // Держим кнопку ~40 нс
        KEY[1] = 1'b1;     // Отпускаем
        $display("t = %0t: KEY[1] отпущена, ждём стробы...", $time);

        // 3. Ждём, пока пройдёт несколько стробов от таймера
        // Для симуляции WORK_CLR_FREQ = 20 тактов CLOCK_50.
        // Ждём, пока uut.u_timer.tick станет 1 (можно ждать время)
        #4000;

        // 4. ПОВТОРНЫЙ СБРОС и снова запуск
        $display("t = %0t: Повторный сброс", $time);
        KEY[0] = 1'b0;
        #50;
        KEY[0] = 1'b1;
        //#20;

        // Запускаем снова
        $display("t = %0t: Повторный запуск", $time);
        KEY[1] = 1'b0;
        #50;
        KEY[1] = 1'b1;

        // Ждём ещё
        #4000;

        $display("Симуляция завершена.");
        $stop;
    end

    // Отладочная печать (для просмотра в консоли)
    always @(LED) begin
        $display("t = %0t LED = %b", $time, LED);
    end

    // Мониторинг ключевых сигналов для волн
    initial begin
        $monitor("t = %0t | KEY=%b | LED=%b | state=%d | started=%d",
                 $time, KEY, LED, uut.u_led.state, uut.u_led.started);
    end

endmodule