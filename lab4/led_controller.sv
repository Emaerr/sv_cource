`timescale 1ns/1ps

module led_controller (
    input  logic i_clk,
    input  logic i_rst,
    input  logic i_en,
    input  logic i_start,
    output logic [7:0] o_led
);

    reg [3:0] state, next_state;
    reg started;
    
    parameter S0=0, S1=1, S2=2, S3=3, S4=4, S5=5, S6=6, S7=7, S8=8;

    // Логика запуска: KEY[1] однократно переводит started в 1
    always @(posedge i_clk or posedge i_rst) begin
        if (i_rst) 
            started <= 0;
        else if (~i_start)
            started <= 1;
    end

    // Переключение состояний
    always @(posedge i_clk or posedge i_rst) begin
        if (i_rst) begin
            state <= S0;
        end else if (started && i_en) begin
            state <= next_state;
        end
    end

    // Логика переходов между состояниями
    always @(*) begin
        case (state)
            S0: next_state = S1;
            S1: next_state = S2;
            S2: next_state = S3;
            S3: next_state = S4;
            S4: next_state = S5;
            S5: next_state = S6;
            S6: next_state = S7;
            S7: next_state = S8;
            S8: next_state = S0;
            default: next_state = S0;
        endcase
    end

    // Выходные значения LED
    always @(*) begin
        if (i_rst) begin
            o_led = 8'b00000000;
        end else begin
            case (state)
                S0: o_led = 8'b10000000;
                S1: o_led = 8'b11000000;
                S2: o_led = 8'b11100000;
                S3: o_led = 8'b11110000;
                S4: o_led = 8'b11111000;
                S5: o_led = 8'b11111100;
                S6: o_led = 8'b11111110;
                S7: o_led = 8'b11111111;
                S8: o_led = 8'b00000000;
                default: o_led = 8'b00000000;
            endcase
        end
    end

endmodule