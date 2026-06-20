module register_sinc (
    input  logic       clk,
    input  logic       rst_n,
    input  logic [6:0] d,
    output logic [6:0] q
);
    always_ff @(posedge clk) begin
        if (rst_n)
        q <= 7'b0;
        else
        q <= d;
    end
endmodule