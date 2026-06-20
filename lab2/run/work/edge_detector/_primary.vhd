library verilog;
use verilog.vl_types.all;
entity edge_detector is
    port(
        i_clk           : in     vl_logic;
        i_rst           : in     vl_logic;
        i_sck           : in     vl_logic;
        o_fall          : out    vl_logic
    );
end edge_detector;
