`timescale 1ns/1ps

module tb_old_data_rom;
    parameter DATA_WIDTH = 32;
    parameter ADDR_WIDTH = 5;
    parameter MEM_DEPTH = 32;
    parameter CLK_PERIOD = 10;   // для 115 МГц период ≈ 8.696 нс, можно поменять на 8.696

    reg clk;
    reg re;
    reg [ADDR_WIDTH-1:0] addr;
    wire [DATA_WIDTH-1:0] dout;

    // Эталонный массив
    reg [DATA_WIDTH-1:0] golden_mem [0:MEM_DEPTH-1];

    // Экземпляр ROM
    old_data_rom #(.DATA_WIDTH(DATA_WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) uut (
        .clk(clk),
        .re(re),
        .addr(addr),
        .dout(dout)
    );

    // Тактовый генератор
    always #(CLK_PERIOD/2) clk = ~clk;

    initial begin
        // Загрузка эталона (простой вызов задачи, без проверки)
        $readmemh("memfile.dat", golden_mem);

        // Инициализация
        clk = 0;
        re = 0;
        addr = 0;

        // Ждём пару тактов для завершения инициализации
        #(2*CLK_PERIOD);

        // Проверяем все 32 ячейки
        for (int i = 0; i < MEM_DEPTH; i++) begin
            @(posedge clk);
            re = 1;
            addr = i;
            @(posedge clk);
            re = 0;
            @(posedge clk);   // дожидаемся выхода dout

            if (dout !== golden_mem[i]) begin
                $display("FAIL: Addr %0d, expected %h, got %h", i, golden_mem[i], dout);
                $stop;
            end else begin
                $display("Addr %0d: %h (PASS)", i, dout);
            end
        end

        $display("All addresses passed.");
        #(5*CLK_PERIOD);
        $stop;
    end
endmodule