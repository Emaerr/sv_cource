module top (
    input  logic [2:0] data0,   
    input  logic [2:0] data1,   
    input  logic [2:0] data2,   
    input  logic [1:0] sel,     
    input  logic [3:0] addr,    
    output logic [11:0] out     
);

    logic [2:0] mux_out;
    logic func_out;

    always_comb begin
        case (sel)
            2'd0: mux_out = data0;
            2'd1: mux_out = data1;
            2'd2: mux_out = data2;
            default: mux_out = '0;
        endcase
    end

    logic_func lf (
        .x1_i (mux_out[2]),
        .x2_i (mux_out[1]),
        .x3_i (mux_out[0]),
        .y_o  (func_out)
    );

    always_comb begin
        out = '0;
        if (addr < 12)
            out[addr] = func_out;
    end

endmodule