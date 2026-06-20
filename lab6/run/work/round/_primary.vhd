library verilog;
use verilog.vl_types.all;
entity round is
    generic(
        INPUT_W         : integer := 11;
        OUTPUT_W        : integer := 8
    );
    port(
        i_data          : in     vl_logic_vector;
        o_data          : out    vl_logic_vector
    );
end round;
