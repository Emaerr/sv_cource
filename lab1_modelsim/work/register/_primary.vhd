library verilog;
use verilog.vl_types.all;
entity \register\ is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        d               : in     vl_logic_vector(6 downto 0);
        q               : out    vl_logic_vector(6 downto 0)
    );
end \register\;
