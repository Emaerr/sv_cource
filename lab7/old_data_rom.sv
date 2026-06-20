`timescale 1ns/1ps

module old_data_rom #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 5,
    parameter MEM_DEPTH = 32
) (
    input  wire                     clk,
    input  wire                     re,
    input  wire [ADDR_WIDTH-1:0]    addr,
    output reg  [DATA_WIDTH-1:0]    dout
);

    reg [DATA_WIDTH-1:0] mem [0:MEM_DEPTH-1];

    initial begin
        $readmemh("memfile.dat", mem);
    end

    always @(posedge clk) begin
        if (re)
            dout <= mem[addr];
    end

endmodule