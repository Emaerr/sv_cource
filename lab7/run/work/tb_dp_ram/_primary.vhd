library verilog;
use verilog.vl_types.all;
entity tb_dp_ram is
    generic(
        DATA_WIDTH      : integer := 32;
        ADDR_WIDTH      : integer := 4;
        CLK_PERIOD      : integer := 10
    );
end tb_dp_ram;
