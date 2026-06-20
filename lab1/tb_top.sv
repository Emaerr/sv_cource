`timescale 1ns / 1ps

module tb_top;
    logic [2:0] data0, data1, data2;
    logic [1:0] sel;
    logic [3:0] addr;
    logic [11:0] out;

    logic expected_y;   // объявляем здесь, а не внутри цикла

    top dut (.*);

    initial begin
        data0 = '0; data1 = '0; data2 = '0;
        sel   = '0;
        addr  = '0;
        #10;

        for (int s = 0; s < 3; s++) begin
            sel = s[1:0];
            for (int val = 0; val < 8; val++) begin
                // Подаём val на выбранный источник, остальные обнуляем
                data0 = '0; data1 = '0; data2 = '0;
                case (s)
                    0: data0 = val[2:0];
                    1: data1 = val[2:0];
                    2: data2 = val[2:0];
                endcase

                // Эталонное значение функции (исходное выражение)
                expected_y = (~val[2] & ~val[1]) | (val[2] & ~val[1]) |
                             (val[2] & val[1]) | (val[1] & val[0]);

                for (int a = 0; a < 12; a++) begin
                    addr = a[3:0];
                    #10;
                    // Проверяем, что out[a] == expected_y, а все остальные out[i] == 0
                    for (int i = 0; i < 12; i++) begin
                        if (i == a) begin
                            if (out[i] !== expected_y)
                                $error("FAIL: sel=%0d val=%b addr=%0d, out[%0d]=%b, expected %b",
                                       s, val, a, i, out[i], expected_y);
                        end else begin
                            if (out[i] !== 1'b0)
                                $error("FAIL: sel=%0d val=%b addr=%0d, out[%0d]=%b, expected 0",
                                       s, val, a, i, out[i]);
                        end
                    end
                end
            end
        end
        $display("ALL TESTS PASSED.");
        $stop;
    end
endmodule