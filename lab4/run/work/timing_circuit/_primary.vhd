library verilog;
use verilog.vl_types.all;
entity timing_circuit is
    generic(
        WORK_CLR_FREQ   : integer := 220000000;
        NUM_FSM_SYCLES  : integer := 9
    );
    port(
        i_system_clk    : in     vl_logic;
        i_arst          : in     vl_logic;
        o_fsm_en        : out    vl_logic;
        o_stage_cnt     : out    vl_logic
    );
end timing_circuit;
