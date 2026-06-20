`timescale 1ns/1ps

module pipeline_formula (
    input  wire         i_clk,
    input  wire         i_rst_n,
    input  signed [7:0] i_a, i_b, i_c, i_e,
    input  wire         i_valid,
    output reg signed [7:0] o_q,
    output reg          o_valid
);

    // ---------- Stage 1 ----------
    reg signed [7:0] a_r, b_r, c_r, e_r;
    reg valid_s1;

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            a_r <= 0; b_r <= 0; c_r <= 0; e_r <= 0;
            valid_s1 <= 0;
        end else begin
            a_r <= i_a; b_r <= i_b; c_r <= i_c; e_r <= i_e;
            valid_s1 <= i_valid;
        end
    end

    wire signed [15:0] b2_full = b_r * b_r;
    wire signed [7:0]  s1_b2_clip;
    clip #(16, 8, 127) clip_b2 (.i_data(b2_full), .o_data(s1_b2_clip));

    wire signed [8:0]  sum1_full = a_r + c_r;
    wire signed [7:0]  s1_sum1_clip;
    clip #(9, 8, 127) clip_sum1 (.i_data(sum1_full), .o_data(s1_sum1_clip));

    wire signed [10:0] e_shift_full = e_r + 8;   // e*0.125 + 1 в Q8.3
    wire signed [7:0]  s1_e_clip;
    clip #(11, 8, 127) clip_e (.i_data(e_shift_full), .o_data(s1_e_clip));

    // ---------- Stage 2 ----------
    reg signed [7:0] r_s2_b2, r_s2_sum1, r_s2_e;
    reg valid_s2;

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            r_s2_b2   <= 0;
            r_s2_sum1 <= 0;
            r_s2_e    <= 0;
            valid_s2  <= 0;
        end else begin
            r_s2_b2   <= s1_b2_clip;
            r_s2_sum1 <= s1_sum1_clip;
            r_s2_e    <= s1_e_clip;
            valid_s2  <= valid_s1;
        end
    end

    wire signed [8:0] sum2_full = r_s2_b2 + r_s2_sum1;
    wire signed [7:0] s2_sum_clip;
    clip #(9, 8, 127) clip_sum2 (.i_data(sum2_full), .o_data(s2_sum_clip));

    // ---------- Stage 3 ----------
    reg signed [7:0] r_s3_sum, r_s3_e;
    reg valid_s3;

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            r_s3_sum <= 0;
            r_s3_e   <= 0;
            valid_s3 <= 0;
        end else begin
            r_s3_sum <= s2_sum_clip;
            r_s3_e   <= r_s2_e;
            valid_s3 <= valid_s2;
        end
    end

    wire signed [10:0] prod_full = r_s3_sum * 5;
    wire signed [7:0]  s3_prod_clip;
    clip #(11, 8, 127) clip_prod (.i_data(prod_full), .o_data(s3_prod_clip));

    // ---------- Stage 4 ----------
    reg signed [7:0] r_s4_prod, r_s4_e;
    reg valid_s4;

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            r_s4_prod <= 0;
            r_s4_e    <= 0;
            valid_s4  <= 0;
        end else begin
            r_s4_prod <= s3_prod_clip;
            r_s4_e    <= r_s3_e;
            valid_s4  <= valid_s3;
        end
    end

    wire signed [10:0] diff_full = r_s4_prod - r_s4_e;

    // ---------- Stage 5 ----------
    reg signed [10:0] r_diff;   // Q8.3 (11 бит)
    reg valid_s5;

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            r_diff  <= 0;
            valid_s5 <= 0;
        end else begin
            r_diff  <= diff_full;
            valid_s5 <= valid_s4;
        end
    end

    wire signed [7:0] final_result;
    round #(11, 8) round_inst (
        .i_data(r_diff),
        .o_data(final_result)
    );

    // Выходной регистр (единственный драйвер o_q и o_valid!)
    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            o_q     <= 0;
            o_valid <= 0;
        end else begin
            o_q     <= final_result;
            o_valid <= valid_s5;
        end
    end
endmodule