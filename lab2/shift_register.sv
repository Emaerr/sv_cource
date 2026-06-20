module shift_register #(
    parameter INPUT_W = 1,
    parameter OUTPUT_W = 14
)(
    input  logic i_clk,
    input  logic i_rst,
    input  logic i_en,
    input  logic [INPUT_W-1:0] i_d,
    output logic [OUTPUT_W-1:0] o_q
);
    // Расчет локального параметра DELAY 
    localparam DELAY = OUTPUT_W / INPUT_W; 

    always_ff @(posedge i_clk) begin
        if (i_rst) begin
            o_q <= '0; // Синхронный сброс [cite: 59]
        end else if (i_en) begin
            o_q <= {o_q[OUTPUT_W-INPUT_W-1:0], i_d}; // Сдвиг данных [cite: 89]
        end
    end
endmodule