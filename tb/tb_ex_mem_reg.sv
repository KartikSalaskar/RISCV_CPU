`timescale 1ns/1ps

module tb_ex_mem_reg;

logic clk;
logic reset;

logic [31:0] alu_result_in;
logic [31:0] alu_result_out;

ex_mem_reg dut(
    .clk(clk),
    .reset(reset),
    .alu_result_in(alu_result_in),
    .alu_result_out(alu_result_out)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    reset = 1;
    #10;

    reset = 0;

    alu_result_in = 32'd15;

    #10;

    $display("ALU Result = %0d", alu_result_out);

    $finish;

end

endmodule