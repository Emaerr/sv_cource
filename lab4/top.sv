`timescale 1ns/1ps

module top (
    input  logic CLOCK_50,
    input  logic [1:0] KEY,   // KEY[0] – сброс, KEY[1] – старт
    output logic [7:0] LED
);

    logic clk_work;
    logic fsm_enable;
    logic stage_cnt;
    logic [7:0] led_state;

    // PLL (заглушка для симуляции)
    my_pll u_pll (
        .inclk0(CLOCK_50),
        .c0(clk_work) // 200 МГц
    );

    // Таймер (пункт 6)
    timing_circuit #(.WORK_CLR_FREQ(220_000_000)) u_timer (
        .i_system_clk(clk_work),
        .i_arst(~KEY[0]),     // Сброс активный HIGH (при нажатии KEY[0])
        .o_fsm_en(fsm_enable),
        .o_stage_cnt(stage_cnt)
    );

    // ЦА светодиодов
    led_controller u_led (
        .i_clk(clk_work),
        .i_rst(~KEY[0]),      // Асинхронный сброс от KEY[0]
        .i_en(fsm_enable),    // Строб раз в 1.1 сек
        .i_start(KEY[1]),     // KEY[1] для первичного запуска
        .o_led(led_state)
    );

    assign LED = led_state;

endmodule