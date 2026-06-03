`timescale 1ns/1ps

module riscv_core(

    input logic clk,
    input logic [31:0] instr,

    output logic [31:0] alu_result

);

logic [6:0] opcode;
logic [4:0] rd;
logic [2:0] funct3;
logic [4:0] rs1;
logic [4:0] rs2;
logic [6:0] funct7;

logic [3:0] alu_sel;

logic reg_write;
logic alu_src;
logic mem_write;

logic mem_read;
logic [31:0] write_back_data;

logic [31:0] read_data1;
logic [31:0] read_data2;

logic [31:0] imm;
logic [31:0] operand_b;

logic [31:0] mem_read_data;

decoder dec(
    .instr(instr),
    .opcode(opcode),
    .rd(rd),
    .funct3(funct3),
    .rs1(rs1),
    .rs2(rs2),
    .funct7(funct7)
);

imm_gen imm_generator(
    .instr(instr),
    .imm(imm)
);

control_unit ctrl(
    .opcode(opcode),
    .funct3(funct3),
    .funct7(funct7),
    .alu_sel(alu_sel),
    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .mem_read(mem_read)
);

register_file rf(
    .clk(clk),
    .we(reg_write),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(write_back_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

assign operand_b = (alu_src) ? imm : read_data2;

alu alu_inst(
    .a(read_data1),
    .b(operand_b),
    .alu_sel(alu_sel),
    .result(alu_result)
);

dmem dmem_inst(
    .clk(clk),
    .mem_write(mem_write),
    .addr(alu_result),
    .write_data(read_data2),
    .read_data(mem_read_data)
);

assign write_back_data =
    (mem_read) ? mem_read_data : alu_result;

endmodule