library verilog;
use verilog.vl_types.all;
entity old_data_rom is
    generic(
        DATA_WIDTH      : integer := 32;
        ADDR_WIDTH      : integer := 5;
        MEM_DEPTH       : integer := 32
    );
    port(
        clk             : in     vl_logic;
        re              : in     vl_logic;
        addr            : in     vl_logic_vector;
        dout            : out    vl_logic_vector
    );
end old_data_rom;
