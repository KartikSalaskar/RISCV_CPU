`timescale 1ns/1ps

module tb_imm_gen;

logic [31:0] instr;
logic [31:0] imm;

imm_gen dut(
    .instr(instr),
    .imm(imm)
);

initial begin

    instr = 32'h00500093; // addi x1,x0,5

    #1;

    $display("Immediate = %0d", imm);

    $finish;

end

endmodule