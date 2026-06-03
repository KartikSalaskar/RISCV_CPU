`timescale 1ns/1ps

module tb_id_ex_reg;

logic clk;
logic reset;

logic [31:0] rs1_data_in;
logic [31:0] rs2_data_in;
logic [31:0] imm_in;

logic [31:0] rs1_data_out;
logic [31:0] rs2_data_out;
logic [31:0] imm_out;

id_ex_reg dut(
    .clk(clk),
    .reset(reset),
    .rs1_data_in(rs1_data_in),
    .rs2_data_in(rs2_data_in),
    .imm_in(imm_in),
    .rs1_data_out(rs1_data_out),
    .rs2_data_out(rs2_data_out),
    .imm_out(imm_out)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    reset = 1;
    #10;

    reset = 0;

    rs1_data_in = 32'd5;
    rs2_data_in = 32'd10;
    imm_in      = 32'd100;

    #10;

    $display("RS1 = %0d", rs1_data_out);
    $display("RS2 = %0d", rs2_data_out);
    $display("IMM = %0d", imm_out);

    $finish;

end

endmodule