`timescale 1ns/1ps

module tb_riscv_top;

logic clk;
logic rst;

logic [31:0] pc_out;
logic [31:0] instr;
logic [31:0] alu_result;

riscv_top dut(
    .clk(clk),
    .rst(rst),
    .pc_out(pc_out),
    .instr(instr),
    .alu_result(alu_result)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    #50;

    $display("================================");
    $display("x1 = %0d", dut.core.rf.regs[1]);
    $display("x2 = %0d", dut.core.rf.regs[2]);
    $display("x3 = %0d", dut.core.rf.regs[3]);
    $display("Memory[0] = %0d", dut.core.dmem_inst.mem[0]);
    $display("================================");
 

    $finish;

end

always @(posedge clk)
begin

    $display("--------------------------------");
    $display("PC         = %0d", pc_out);
    $display("Instruction= %h", instr);
    $display("IMM       = %0d", dut.core.imm);
    $display("ALU_SRC   = %0d", dut.core.alu_src);
    $display("ALU Result = %0d", alu_result);
    $display("--------------------------------");

end

endmodule