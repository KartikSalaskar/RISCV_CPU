`timescale 1ns/1ps

module tb_alu;

logic [31:0] a;
logic [31:0] b;
logic [3:0] alu_sel;

logic [31:0] result;

alu dut(
    .a(a),
    .b(b),
    .alu_sel(alu_sel),
    .result(result)
);

initial begin

    a = 32'd10;
    b = 32'd5;

    alu_sel = 0;
    #1;
    $display("ADD = %0d", result);

    alu_sel = 1;
    #1;
    $display("SUB = %0d", result);

    alu_sel = 2;
    #1;
    $display("AND = %0d", result);

    alu_sel = 3;
    #1;
    $display("OR = %0d", result);

    $finish;

end

endmodule