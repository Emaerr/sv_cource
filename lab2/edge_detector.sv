module edge_detector (
    input  logic i_clk,
    input  logic i_rst,
    input  logic i_sck,
    output logic o_fall
);
    logic sck_d;
    
    // Простейший D-триггер для задержки сигнала [cite: 235]
    always_ff @(posedge i_clk) begin
        if (i_rst) begin // Синхронный сброс, активная '1' 
            sck_d <= 1'b0;
        end else begin
            sck_d <= i_sck;
        end
    end
    
    // Логическая схема детектора заднего фронта [cite: 224, 225]
    assign o_fall = ~i_sck & sck_d; 
endmodule