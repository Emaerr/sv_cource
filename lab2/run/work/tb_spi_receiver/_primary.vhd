library verilog;
use verilog.vl_types.all;
entity tb_spi_receiver is
    generic(
        INPUT_W         : integer := 1;
        OUTPUT_W        : integer := 14
    );
end tb_spi_receiver;
