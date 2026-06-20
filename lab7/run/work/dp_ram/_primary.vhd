library verilog;
use verilog.vl_types.all;
entity dp_ram is
    generic(
        DATA_WIDTH      : integer := 32;
        ADDR_WIDTH      : integer := 4
    );
    port(
        clk             : in     vl_logic;
        wr_en           : in     vl_logic;
        wr_addr         : in     vl_logic_vector;
        wr_data         : in     vl_logic_vector;
        rd_en           : in     vl_logic;
        rd_addr         : in     vl_logic_vector;
        rd_data         : out    vl_logic_vector
    );
end dp_ram;
