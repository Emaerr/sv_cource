library verilog;
use verilog.vl_types.all;
entity led_controller is
    generic(
        S0              : integer := 0;
        S1              : integer := 1;
        S2              : integer := 2;
        S3              : integer := 3;
        S4              : integer := 4;
        S5              : integer := 5;
        S6              : integer := 6;
        S7              : integer := 7;
        S8              : integer := 8
    );
    port(
        i_clk           : in     vl_logic;
        i_rst           : in     vl_logic;
        i_en            : in     vl_logic;
        i_start         : in     vl_logic;
        o_led           : out    vl_logic_vector(7 downto 0)
    );
end led_controller;
