module spi_counter #(
    parameter MAX_VAL = 14
)(
    input  logic i_clk,
    input  logic i_rst,
    input  logic i_en,
    output logic o_done
);
    logic [3:0] count; // 4 бита достаточно для счета до 14
    logic local_reset;

    always_ff @(posedge i_clk) begin
        if (i_rst | local_reset) begin
            count <= '0; // Сброс глобальный или локальный [cite: 125, 126]
        end else if (i_en) begin
            count <= count + 1'b1; // Инкремент [cite: 128]
        end
    end

    // Локальный сброс при достижении заданного числа [cite: 131]
    assign local_reset = (count == (MAX_VAL - 1)) ? i_en : 1'b0; 
    assign o_done = local_reset;
endmodule