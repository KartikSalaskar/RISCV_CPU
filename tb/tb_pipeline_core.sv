`timescale 1ns/1ps

module tb_pipeline_core;

logic clk;
logic reset;

riscv_pipeline_core dut(
    .clk(clk),
    .reset(reset)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    reset = 1;
    #10;

    reset = 0;

    #50;

    $finish;

end

always @(posedge clk)
begin

    $display("--------------------------------");

    $display("PC              = %0d", dut.pc);
    $display("IF_ID_PC        = %0d", dut.if_id_pc);
    $display("IF_ID_INSTR     = %h", dut.if_id_instr);

    $display("RS1             = %0d", dut.rs1);
    $display("RS2             = %0d", dut.rs2);
    $display("RD              = %0d", dut.rd);

    $display("READ_DATA1      = %0d", dut.read_data1);
    $display("READ_DATA2      = %0d", dut.read_data2);

    $display("IMM             = %0d", dut.imm);

    $display("ID_EX_RS1_DATA  = %0d", dut.id_ex_rs1_data);
    $display("ID_EX_RS2_DATA  = %0d", dut.id_ex_rs2_data);
    $display("ID_EX_IMM       = %0d", dut.id_ex_imm);

    $display("ALU_RESULT      = %0d", dut.alu_result);
    $display("EX_MEM_RESULT   = %0d", dut.ex_mem_alu_result);

    $display("MEM_WB_DATA    = %0d", dut.mem_wb_data);

    $display("--------------------------------");

end

initial begin
    $dumpfile("pipeline.vcd");

    $dumpvars(0, tb_pipeline_core);
    $dumpvars(0, tb_pipeline_core.dut);

end

endmodule