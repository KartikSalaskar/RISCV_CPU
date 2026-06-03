`timescale 1ns/1ps

module riscv_top(

    input logic clk,
    input logic rst,

    output logic [31:0] pc_out,
    output logic [31:0] instr,
    output logic [31:0] alu_result

);

pc pc_inst(
    .clk(clk),
    .rst(rst),
    .pc_out(pc_out)
);

imem imem_inst(
    .addr(pc_out),
    .instr(instr)
);

riscv_core core(
    .clk(clk),
    .instr(instr),
    .alu_result(alu_result)
);

endmodule