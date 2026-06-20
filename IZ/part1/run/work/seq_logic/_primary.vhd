library verilog;
use verilog.vl_types.all;
entity seq_logic is
    port(
        clk             : in     vl_logic;
        a               : in     vl_logic;
        b               : in     vl_logic;
        c               : in     vl_logic;
        d               : in     vl_logic;
        y               : out    vl_logic
    );
end seq_logic;
