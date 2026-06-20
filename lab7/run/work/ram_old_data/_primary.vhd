library verilog;
use verilog.vl_types.all;
entity ram_old_data is
    generic(
        DATA_W          : integer := 32;
        ADDR_W          : integer := 9;
        DEPTH           : integer := 320
    );
    port(
        clk             : in     vl_logic;
        wren_a          : in     vl_logic;
        rden_b          : in     vl_logic;
        address_a       : in     vl_logic_vector;
        address_b       : in     vl_logic_vector;
        data_a          : in     vl_logic_vector;
        byteena_a       : in     vl_logic_vector(1 downto 0);
        q_b             : out    vl_logic_vector
    );
end ram_old_data;
