module tb_seq_logic;
    logic clk;
    logic a, b, c, d;
    logic y;
    
    // Подключение тестируемого модуля (uut)
    seq_logic uut (.*);

    // Генерация тактового сигнала (период 10 единиц времени)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Подача тестовых воздействий
    initial begin
        // Инициализация
        // Подаем первые данные
        {a,b,c,d} = 0; 
        @(posedge clk); // Такт 1. Данные внутри регистров.
        @(posedge clk); // Такт 2. На выходе y появился результат для входных данных = 0.
        @(posedge clk);

        for (int i = 1; i < 16; i++) begin
            {a,b,c,d} = i;        // Задали следующее значение
            @(posedge clk);       // Ждем такт
            $display("Input: %b, Output: %b", {a,b,c,d}, y); // Получили результат для предыдущей итерации
        end
        $display("--- Verification Finished ---");
        $stop;
    end
endmodule