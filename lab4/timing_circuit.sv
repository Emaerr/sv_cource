module timing_circuit #(
    parameter WORK_CLR_FREQ = 220000000,
    parameter NUM_FSM_SYCLES = 9
) (
    input  logic i_system_clk, // Входной тактовый сигнал системы
    input  logic i_arst,       // Асинхронный сброс
    output logic o_fsm_en,     // Разрешение работы FSM
    output logic o_stage_cnt   // Сигнал переключения этапов работы
);

    logic work_clk;
    assign work_clk = i_system_clk;

    //Счетчик промежутков времени (генерирует strob_1s)
    logic [31:0] time_counter_q;
    logic strob_1s;

    always_ff @(posedge work_clk or posedge i_arst) begin
        if (i_arst) begin
            time_counter_q <= 32'b0;
        end else begin
            if (time_counter_q == WORK_CLR_FREQ - 1) begin
                time_counter_q <= 32'b0;
            end else begin
                time_counter_q <= time_counter_q + 1'b1;
            end
        end
    end

    assign strob_1s = (time_counter_q == WORK_CLR_FREQ - 1);

    // D-триггер для формирования o_fsm_en
    always_ff @(posedge work_clk or posedge i_arst) begin
        if (i_arst) begin
            o_fsm_en <= 1'b0;
        end else begin
            o_fsm_en <= strob_1s;
        end
    end

    //Счетчик рабочих циклов
    logic [31:0] cycle_counter_q;
    logic stage_comp;

    always_ff @(posedge work_clk or posedge i_arst) begin
        if (i_arst) begin
            cycle_counter_q <= 32'b0;
        end else begin
            if (cycle_counter_q == NUM_FSM_SYCLES - 1) begin
                cycle_counter_q <= 32'b0;
            end else begin
                cycle_counter_q <= cycle_counter_q + 1'b1;
            end
        end
    end

    assign stage_comp = (cycle_counter_q == NUM_FSM_SYCLES - 1);

    always_ff @(posedge work_clk or posedge i_arst) begin
        if (i_arst) begin
            o_stage_cnt <= 1'b0;
        end else begin
            o_stage_cnt <= stage_comp;
        end
    end

endmodule