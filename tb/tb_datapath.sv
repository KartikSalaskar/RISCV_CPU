`timescale 1ns/1ps

module tb_datapath;

logic [31:0] instr;

logic [6:0] opcode;
logic [4:0] rd;
logic [2:0] funct3;
logic [4:0] rs1;
logic [4:0] rs2;
logic [6:0] funct7;

logic clk;
logic [31:0] read_data1;
logic [31:0] read_data2;

logic [31:0] alu_result;

decoder dec(
    .instr(instr),
    .opcode(opcode),
    .rd(rd),
    .funct3(funct3),
    .rs1(rs1),
    .rs2(rs2),
    .funct7(funct7)
);

register_file rf(
    .clk(clk),
    .we(1'b0),
    .rs1(rs1),
    .rs2(rs2),
    .rd(5'd0),
    .write_data(32'd0),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

alu alu_inst(
    .a(read_data1),
    .b(read_data2),
    .alu_sel(4'd0),
    .result(alu_result)
);

initial begin

    clk = 0;

    // add x3,x1,x2
    instr = 32'h002081B3;

    #1;

    $display("rs1 value = %0d", read_data1);
    $display("rs2 value = %0d", read_data2);
    $display("alu result = %0d", alu_result);

    $finish;
end

endmodule