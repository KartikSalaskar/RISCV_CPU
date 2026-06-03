`timescale 1ns/1ps

module tb_branch_adder;

logic [31:0] pc;
logic [31:0] branch_imm;

logic [31:0] branch_target;

branch_adder dut(
    .pc(pc),
    .branch_imm(branch_imm),
    .branch_target(branch_target)
);

initial begin

    pc = 32'd8;
    branch_imm = 32'd8;

    #1;

    $display("Branch Target = %0d", branch_target);

    $finish;

end

endmodule