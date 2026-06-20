library verilog;
use verilog.vl_types.all;
entity spi_receiver is
    generic(
        INPUT_W         : integer := 1;
        OUTPUT_W        : integer := 14
    );
    port(
        i_clk           : in     vl_logic;
        i_rst           : in     vl_logic;
        i_sck           : in     vl_logic;
        i_mosi          : in     vl_logic;
        i_ssn           : in     vl_logic;
        o_data          : out    vl_logic_vector;
        o_valid         : out    vl_logic
    );
end spi_receiver;
