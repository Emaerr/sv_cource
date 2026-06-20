module seq_logic (
    input  logic clk,
    input  logic a, b, c, d,
    output logic y
);
    logic a_r, b_r, c_r, d_r;
    logic y_comb;

    always_ff @(posedge clk) begin
        a_r <= a;
        b_r <= b;
        c_r <= c;
        d_r <= d;
    end

    assign y_comb = (a_r | b_r) & (c_r | d_r) | ((c_r | a_r) & d_r);

    always_ff @(posedge clk) begin
        y <= y_comb;
    end
endmodule