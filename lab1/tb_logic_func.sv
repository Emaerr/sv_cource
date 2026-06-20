`timescale 1ns / 1ps

module tb_logic_func;
    logic x1, x2, x3;
    logic y;

    logic_func dut (
        .x1_i (x1),
        .x2_i (x2),
        .x3_i (x3),
        .y_o  (y)
    );

    initial begin
        $display("x1 x2 x3 | y");
        for (int i = 0; i < 8; i++) begin
            {x1, x2, x3} = i[2:0];
            #10;
            $display("%b  %b  %b  | %b", x1, x2, x3, y);
        end
        $display("Test completed.");
        $stop;
    end
endmodule