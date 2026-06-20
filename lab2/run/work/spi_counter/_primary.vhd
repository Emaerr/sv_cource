library verilog;
use verilog.vl_types.all;
entity spi_counter is
    generic(
        MAX_VAL         : integer := 14
    );
    port(
        i_clk           : in     vl_logic;
        i_rst           : in     vl_logic;
        i_en            : in     vl_logic;
        o_done          : out    vl_logic
    );
end spi_counter;
