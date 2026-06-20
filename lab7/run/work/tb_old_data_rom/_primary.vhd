library verilog;
use verilog.vl_types.all;
entity tb_old_data_rom is
    generic(
        DATA_WIDTH      : integer := 32;
        ADDR_WIDTH      : integer := 5;
        MEM_DEPTH       : integer := 32;
        CLK_PERIOD      : integer := 10
    );
end tb_old_data_rom;
