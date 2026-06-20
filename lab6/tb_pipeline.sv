`timescale 1ns/1ps

module tb_pipeline;
    reg         i_clk;
    reg         i_rst_n;
    reg signed [7:0] i_a, i_b, i_c, i_e;
    reg         i_valid;
    wire signed [7:0] o_q;
    wire        o_valid;

    parameter CLK_PERIOD = 10;

    pipeline_formula uut (
        .i_clk    (i_clk),
        .i_rst_n  (i_rst_n),
        .i_a      (i_a),
        .i_b      (i_b),
        .i_c      (i_c),
        .i_e      (i_e),
        .i_valid  (i_valid),
        .o_q      (o_q),
        .o_valid  (o_valid)
    );

    initial i_clk = 0;
    always #(CLK_PERIOD/2) i_clk = ~i_clk;

    // ---- Золотая модель ----
    function [7:0] golden_model;
        input signed [7:0] a, b, c, e;
        reg signed [15:0] b2_full;
        reg signed [8:0]  sum1_full;
        reg signed [10:0] e_shift_full;
        reg signed [7:0]  b2_clip, sum1_clip, e_clip;
        reg signed [8:0]  sum2_full;
        reg signed [7:0]  sum2_clip;
        reg signed [10:0] prod_full;
        reg signed [7:0]  prod_clip;
        reg signed [10:0] diff_full;
        reg signed [7:0]  round_result;
        begin
            b2_full = b * b;
            b2_clip = (b2_full > 127) ? 127 : (b2_full < -128) ? -128 : b2_full[7:0];
            sum1_full = a + c;
            sum1_clip = (sum1_full > 127) ? 127 : (sum1_full < -128) ? -128 : sum1_full[7:0];
            e_shift_full = e + 8;
            e_clip = (e_shift_full > 127) ? 127 : (e_shift_full < -128) ? -128 : e_shift_full[7:0];
            sum2_full = b2_clip + sum1_clip;
            sum2_clip = (sum2_full > 127) ? 127 : (sum2_full < -128) ? -128 : sum2_full[7:0];
            prod_full = sum2_clip * 5;
            prod_clip = (prod_full > 127) ? 127 : (prod_full < -128) ? -128 : prod_full[7:0];
            diff_full = prod_clip - e_clip;
            round_result = (diff_full + 4) >>> 3;
            golden_model = round_result;
        end
    endfunction

    function real math_result;
        input signed [7:0] a, b, c, e;
        begin
            math_result = ((b*b + a + c)*1.0) / 1.6 - (e*0.125 + 1);
        end
    endfunction

    reg signed [7:0] tests [0:4][3:0];
    integer i;

    initial begin
        // Тестовые векторы
        tests[0][0] = 8'd1;  tests[0][1] = 8'd1;  tests[0][2] = 8'd1;  tests[0][3] = 8'd1;
        tests[1][0] = 8'd10; tests[1][1] = 8'd2;  tests[1][2] = 8'd5;  tests[1][3] = 8'd8;
        tests[2][0] = 8'd0;  tests[2][1] = 8'd0;  tests[2][2] = 8'd0;  tests[2][3] = 8'd0;
        tests[3][0] = 8'd50; tests[3][1] = 8'd10; tests[3][2] = 8'd20; tests[3][3] = 8'd16;
        tests[4][0] = 8'd127; tests[4][1] = 8'd127; tests[4][2] = 8'd127; tests[4][3] = 8'd127;

        // Сброс
        i_rst_n = 0;
        i_valid = 0;
        i_a = 0; i_b = 0; i_c = 0; i_e = 0;
        repeat(3) @(posedge i_clk);
        i_rst_n = 1;
        repeat(2) @(posedge i_clk); // даём конвейеру выйти из сброса

        for (i = 0; i < 5; i = i + 1) begin
            // Подаём данные ровно на одном такте
            @(posedge i_clk);
            i_valid = 1;
            i_a = tests[i][0];
            i_b = tests[i][1];
            i_c = tests[i][2];
            i_e = tests[i][3];
            @(posedge i_clk);
            i_valid = 0;

            // Ждём, пока o_valid станет 1 (а не считаем такты)
            wait(o_valid == 1);

            // Теперь проверяем результат (o_q уже корректен)
            $display("==========================================");
            $display("Test %0d: a=%d, b=%d, c=%d, e=%d", i,
                tests[i][0], tests[i][1], tests[i][2], tests[i][3]);
            $display("  Math  value: %f", math_result(tests[i][0], tests[i][1], tests[i][2], tests[i][3]));
            $display("  Golden model: %d", golden_model(tests[i][0], tests[i][1], tests[i][2], tests[i][3]));
            $display("  RTL output  : %d", o_q);
            if (o_q === golden_model(tests[i][0], tests[i][1], tests[i][2], tests[i][3]))
                $display("  RESULT: PASS");
            else
                $display("  RESULT: FAIL");
            $display("==========================================\n");

            // Ждём ещё тактов, чтобы конвейер опустел перед следующим тестом
            repeat(8) @(posedge i_clk);
        end

        #200;
        $stop;
    end

endmodule