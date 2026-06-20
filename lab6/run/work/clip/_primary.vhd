library verilog;
use verilog.vl_types.all;
entity clip is
    generic(
        INPUT_W         : integer := 16;
        OUTPUT_W        : integer := 8;
        THRESHOLD       : integer := 127
    );
    port(
        i_data          : in     vl_logic_vector;
        o_data          : out    vl_logic_vector
    );
end clip;
