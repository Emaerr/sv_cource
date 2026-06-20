module logic_func (
    input  logic x1_i, x2_i, x3_i,
    output logic y_o
);
    assign y_o = (~x1_i & ~x2_i) | (x1_i & ~x2_i) | (x1_i & x2_i) | (x2_i & x3_i);
endmodule