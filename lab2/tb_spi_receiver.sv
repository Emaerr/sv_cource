`timescale 1ns / 1ps

module tb_spi_receiver();

    // Параметры варианта 1
    parameter INPUT_W = 1;
    parameter OUTPUT_W = 14;

    // Сигналы
    logic i_clk;
    logic i_rst;
    logic i_sck;
    logic i_ssn;
    logic [INPUT_W-1:0] i_mosi;
    logic [OUTPUT_W-1:0] o_data;
    logic o_valid;

    // Очередь для хранения эталонных данных (что отправили, то и должны получить)
    logic [OUTPUT_W-1:0] ethalon_data[$];
    int error_counter = 0;
    logic [OUTPUT_W-1:0] test_word;

    // Подключение тестируемого модуля (DUT) [cite: 155-162]
    spi_receiver #(
        .INPUT_W(INPUT_W),
        .OUTPUT_W(OUTPUT_W)
    ) dut (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_sck(i_sck),
        .i_ssn(i_ssn),
        .i_mosi(i_mosi),
        .o_data(o_data),
        .o_valid(o_valid)
    );

    // 1. Генерация системной частоты i_clk = 100 МГц (период 10 нс) [cite: 263]
    initial begin
        i_clk = 1'b0;
        forever #5 i_clk = ~i_clk;
    end

    // 2. Генерация SCK = 50 МГц (период 20 нс), зависит от i_ssn 
    // Режим {CPHA, CPOL} = 2'b00 -> в покое SCK = 0.
    initial begin
        i_sck = 1'b0;
        forever begin
            if (~i_ssn) begin
                #10 i_sck = 1'b1;
                #10 i_sck = 1'b0;
            end else begin
                i_sck = 1'b0;
                #1; // Ждем изменения i_ssn
            end
        end
    end

    // Таск (подпрограмма) для побитовой передачи данных [cite: 280-284]
    task send_data(logic [OUTPUT_W-1:0] data, input logic hold_ssn);
        ethalon_data.push_back(data); // Сохраняем в эталонную очередь
        
        // Активируем выбор устройства
        i_ssn = 1'b0; 
        
        for (int k = 0; k < OUTPUT_W; k++) begin
            @(posedge i_sck); // 1. Ждем ПЕРЕДНЕГО фронта SCK
            i_mosi = data[OUTPUT_W - 1 - k]; // Передача: меняем данные строго по переднему фронту
            
            @(negedge i_sck); // 2. Ждем ЗАДНЕГО фронта SCK (в этот момент DUT будет захватывать бит)
        end
        
        // Если это не пакетный режим, снимаем выбор устройства
        if (!hold_ssn) begin
            #15 i_ssn = 1'b1;
        end
    endtask

    // 3. Блок автоматической проверки результатов [cite: 203-213, 285] 
    initial begin
        logic [OUTPUT_W-1:0] expected; // Объявляем переменную здесь (без инициализации)
        
        forever begin
            @(posedge i_clk);
            if (o_valid) begin
                expected = ethalon_data.pop_front(); // Просто присваиваем значение внутри условия
                if (o_data !== expected) begin
                    error_counter++;
                    $display("ERROR: Expected %h, Received %h", expected, o_data);
                end else begin
                    $display("SUCCESS: Sended %h, Received %h", expected, o_data);
                end
            end
        end
    end

    // 4. Основной сценарий тестирования 
    initial begin
        // Начальные значения
        i_ssn = 1'b1;
        i_mosi = 1'b0;
        
        // Генерация синхронного сброса (активный '1') [cite: 264-265]
        i_rst <= 1'b1; 
        repeat(5) @(posedge i_clk);
        i_rst <= 1'b0;
        repeat(5) @(posedge i_clk);

        // --- ТЕСТ 1: Единичная передача --- [cite: 292]
        $display("=== TEST 1: Single Transfer ===");
        test_word = $urandom & 14'h3FFF; // Генерируем 14 бит с помощью маски 
        $display("Loaded data: %h", test_word);
        send_data(test_word, 1'b0); // hold_ssn = 0
        repeat(20) @(posedge i_clk); // Небольшая пауза после приема

        // --- ТЕСТ 2: Одиночный режим (с паузами 100 тактов) --- [cite: 293-294]
        $display("=== TEST 2: Single Mode (with pauses) ===");
        for (int i = 0; i < 3; i++) begin
            test_word = $urandom & 14'h3FFF;
            $display("Loaded data %d: %h", i, test_word);
            send_data(test_word, 1'b0);
            
            // Пауза между посылками в 100 тактов системной частоты
            repeat(100) @(posedge i_clk); 
        end

        // --- ТЕСТ 3: Пакетный режим (без пауз, SSN не прерывается) --- [cite: 295-296]
        $display("=== TEST 3: Burst Mode (no pauses) ===");
        for (int i = 0; i < 3; i++) begin
            test_word = $urandom & 14'h3FFF;
            $display("Loaded data %d: %h", i, test_word);
            
            // Удерживаем SSN в '0' для первых двух посылок (i=0, i=1)
            send_data(test_word, (i < 2)); 
        end
        repeat(20) @(posedge i_clk);

        // 5. Вывод результатов [cite: 286-290]
        $display("=== END OF TESTS ===");
        $display("Total number of errors: %d", error_counter);
        if (error_counter > 0) begin
            $display("FAIL - see log above");
        end else begin
            $display("PASS");
        end
        $stop; // Остановка симуляции [cite: 220]
    end

endmodule