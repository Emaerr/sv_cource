// Заглушка для симуляции вместо настоящего PLL
module my_pll (
    input  logic inclk0,
    output logic c0
);
    assign c0 = inclk0; // Просто передаем 50 МГц на выход
endmodule