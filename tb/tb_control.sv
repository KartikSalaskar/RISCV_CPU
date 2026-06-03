`timescale 1ns/1ps

module tb_control;

logic [6:0] opcode;
logic [2:0] funct3;
logic [6:0] funct7;

logic [3:0] alu_sel;
logic reg_write;
logic alu_src;
logic mem_write;
logic mem_read;

control_unit dut(
    .opcode(opcode),
    .funct3(funct3),
    .funct7(funct7),
    .alu_sel(alu_sel),
    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .mem_read(mem_read)
);

initial begin

    // ADD
    opcode = 7'b0110011;
    funct7 = 7'b0000000;
    funct3 = 3'b000;
    #1;
    $display("ADD: alu_sel=%0d reg_write=%0d", alu_sel, reg_write);

    // SUB
    funct7 = 7'b0100000;
    funct3 = 3'b000;
    #1;
    $display("SUB: alu_sel=%0d reg_write=%0d", alu_sel, reg_write);

    // AND
    funct7 = 7'b0000000;
    funct3 = 3'b111;
    #1;
    $display("AND: alu_sel=%0d reg_write=%0d", alu_sel, reg_write);

    // OR
    funct7 = 7'b0000000;
    funct3 = 3'b110;
    #1;
    $display("OR : alu_sel=%0d reg_write=%0d", alu_sel, reg_write);

    // ADDI
    opcode = 7'b0010011;
    #1;
    $display("ADDI: alu_src=%0d reg_write=%0d", alu_src, reg_write);

    // SW
    opcode = 7'b0100011;
    #1;
    $display("SW: mem_write=%0d alu_src=%0d", mem_write, alu_src);

    // LW
    opcode = 7'b0000011;
    #1;
    $display("LW: mem_read=%0d reg_write=%0d", mem_read, reg_write);

    $finish;

end

endmodule