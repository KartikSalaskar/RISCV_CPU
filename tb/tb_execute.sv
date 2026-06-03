`timescale 1ns/1ps

module tb_execute;

logic clk;

// Instruction
logic [31:0] instr;

// Decoder outputs
logic [6:0] opcode;
logic [4:0] rd;
logic [2:0] funct3;
logic [4:0] rs1;
logic [4:0] rs2;
logic [6:0] funct7;

// Control output
logic [3:0] alu_sel;

// Register file outputs
logic [31:0] read_data1;
logic [31:0] read_data2;

// ALU output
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

control_unit ctrl(
    .opcode(opcode),
    .funct3(funct3),
    .funct7(funct7),
    .alu_sel(alu_sel)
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
    .alu_sel(alu_sel),
    .result(alu_result)
);

initial begin

    clk = 0;

    // add x3,x1,x2
    instr = 32'h002081B3;

    #1;

    $display("-------------------------");
    $display("Instruction = %h", instr);
    $display("rs1 = x%0d", rs1);
    $display("rs2 = x%0d", rs2);
    $display("rd  = x%0d", rd);
    $display("operand1 = %0d", read_data1);
    $display("operand2 = %0d", read_data2);
    $display("alu_sel  = %0d", alu_sel);
    $display("result   = %0d", alu_result);
    $display("-------------------------");

    $finish;

end

endmodule