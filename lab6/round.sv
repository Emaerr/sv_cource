`timescale 1ns/1ps

module round #(
    parameter INPUT_W  = 11,
    parameter OUTPUT_W = 8
)(
    input  signed [INPUT_W-1:0]  i_data,
    output reg signed [OUTPUT_W-1:0] o_data
);
    localparam FRAC_W = INPUT_W - OUTPUT_W; // 3

    wire signed [OUTPUT_W-1:0] int_part;
    wire [FRAC_W-1:0] frac;
    wire sign;
    wire round_bit;
    reg signed [OUTPUT_W-1:0] adjusted;

    assign int_part  = i_data[INPUT_W-1 : INPUT_W-OUTPUT_W];
    assign frac      = i_data[INPUT_W-OUTPUT_W-1 : 0];
    assign sign      = i_data[INPUT_W-1];
    assign round_bit = (FRAC_W > 0) ? frac[FRAC_W-1] : 1'b0;

    always @* begin
        if (sign == 1'b1)
            adjusted = int_part - 1;
        else
            adjusted = int_part + 1;
    end

    always @* begin
        if (FRAC_W == 0)
            o_data = i_data;
        else begin
            if (round_bit == 1'b1)
                o_data = adjusted;
            else
                o_data = int_part;
        end
    end
endmodule