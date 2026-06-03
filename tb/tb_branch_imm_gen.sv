`timescale 1ns/1ps

module tb_branch_imm_gen;

logic [31:0] instr;
logic [31:0] branch_imm;

branch_imm_gen dut(
    .instr(instr),
    .branch_imm(branch_imm)
);

initial begin

    instr = 32'h00208463;

    #1;

    $display("Branch Imm = %0d", branch_imm);

    $finish;

end

endmodule