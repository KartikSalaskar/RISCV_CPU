`timescale 1ns/1ps

module tb_fetch;

logic clk;
logic rst;

logic [31:0] pc_out;
logic [31:0] instr;

// PC
pc pc_inst(
    .clk(clk),
    .rst(rst),
    .pc_out(pc_out)
);

// Instruction Memory
imem imem_inst(
    .addr(pc_out),
    .instr(instr)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    #100;

    $finish;
end

always @(posedge clk) begin
    $display("PC = %0d  Instruction = %h", pc_out, instr);
end

endmodule