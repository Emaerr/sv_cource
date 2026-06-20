`timescale 1ns/1ps

module clip #(
    parameter INPUT_W   = 16,
    parameter OUTPUT_W  = 8,
    parameter THRESHOLD = 127
)(
    input  signed [INPUT_W-1:0]  i_data,
    output reg signed [OUTPUT_W-1:0] o_data
);
    always @* begin
        if (i_data > THRESHOLD)       o_data = THRESHOLD;
        else if (i_data < -THRESHOLD) o_data = -THRESHOLD;
        else                          o_data = i_data;
    end
endmodule