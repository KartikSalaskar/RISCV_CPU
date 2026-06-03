`timescale 1ns/1ps

module tb_if_id_reg;

logic clk;
logic reset;

logic [31:0] pc_in;
logic [31:0] instr_in;

logic [31:0] pc_out;
logic [31:0] instr_out;

if_id_reg dut(
    .clk(clk),
    .reset(reset),
    .pc_in(pc_in),
    .instr_in(instr_in),
    .pc_out(pc_out),
    .instr_out(instr_out)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    reset = 1;
    #10;

    reset = 0;

    pc_in    = 32'd100;
    instr_in = 32'h00500093;

    #10;

    $display("PC    = %0d", pc_out);
    $display("INSTR = %h", instr_out);

    $finish;

end

endmodule