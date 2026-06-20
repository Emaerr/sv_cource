library verilog;
use verilog.vl_types.all;
entity tb_ram_old_data is
    generic(
        DATA_W          : integer := 32;
        ADDR_W          : integer := 9;
        DEPTH           : integer := 320
    );
end tb_ram_old_data;
