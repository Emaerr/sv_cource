library verilog;
use verilog.vl_types.all;
entity shift_register is
    generic(
        INPUT_W         : integer := 1;
        OUTPUT_W        : integer := 14
    );
    port(
        i_clk           : in     vl_logic;
        i_rst           : in     vl_logic;
        i_en            : in     vl_logic;
        i_d             : in     vl_logic_vector;
        o_q             : out    vl_logic_vector
    );
end shift_register;
