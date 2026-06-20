library verilog;
use verilog.vl_types.all;
entity pipeline_formula is
    port(
        i_clk           : in     vl_logic;
        i_rst_n         : in     vl_logic;
        i_a             : in     vl_logic_vector(7 downto 0);
        i_b             : in     vl_logic_vector(7 downto 0);
        i_c             : in     vl_logic_vector(7 downto 0);
        i_e             : in     vl_logic_vector(7 downto 0);
        i_valid         : in     vl_logic;
        o_q             : out    vl_logic_vector(7 downto 0);
        o_valid         : out    vl_logic
    );
end pipeline_formula;
