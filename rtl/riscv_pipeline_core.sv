`timescale 1ns/1ps

module riscv_pipeline_core(

    input logic clk,
    input logic reset

);

logic [31:0] pc;
logic [31:0] instr;

// Decoder Signals
logic [6:0] opcode;
logic [4:0] rd;
logic [2:0] funct3;
logic [4:0] rs1;
logic [4:0] rs2;
logic [6:0] funct7;

// Register File Signals
logic [31:0] read_data1;
logic [31:0] read_data2;

// Immediate Generator Signal
logic [31:0] imm;

// IF/ID Signals
logic [31:0] if_id_pc;
logic [31:0] if_id_instr;

// ID/EX Signals
logic [31:0] id_ex_rs1_data;
logic [31:0] id_ex_rs2_data;
logic [31:0] id_ex_imm;
logic [31:0] alu_result;
logic [31:0] ex_mem_alu_result;
logic [31:0] mem_wb_data;


//====================================================
// Program Counter
//====================================================

always_ff @(posedge clk) begin

    if(reset)
        pc <= 32'd0;
    else
        pc <= pc + 32'd4;

end


//====================================================
// Temporary Instruction Source
//====================================================

assign instr = 32'h00500093; // addi x1,x0,5


//====================================================
// IF/ID Register
//====================================================

if_id_reg ifid(

    .clk(clk),
    .reset(reset),

    .pc_in(pc),
    .instr_in(instr),

    .pc_out(if_id_pc),
    .instr_out(if_id_instr)

);


//====================================================
// Decoder
//====================================================

decoder dec(

    .instr(if_id_instr),

    .opcode(opcode),
    .rd(rd),
    .funct3(funct3),
    .rs1(rs1),
    .rs2(rs2),
    .funct7(funct7)

);


//====================================================
// Immediate Generator
//====================================================

imm_gen imm_generator(

    .instr(if_id_instr),
    .imm(imm)

);


//====================================================
// Register File
//====================================================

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


//====================================================
// ID/EX Register
//====================================================

id_ex_reg idex(

    .clk(clk),
    .reset(reset),

    .rs1_data_in(read_data1),
    .rs2_data_in(read_data2),
    .imm_in(imm),

    .rs1_data_out(id_ex_rs1_data),
    .rs2_data_out(id_ex_rs2_data),
    .imm_out(id_ex_imm)

);

alu alu_inst(

    .a(id_ex_rs1_data),
    .b(id_ex_imm),

    .alu_sel(4'd0), // ADD

    .result(alu_result)

);

ex_mem_reg exmem(

    .clk(clk),
    .reset(reset),

    .alu_result_in(alu_result),

    .alu_result_out(ex_mem_alu_result)

);

mem_wb_reg memwb(

    .clk(clk),
    .reset(reset),

    .write_data_in(ex_mem_alu_result),

    .write_data_out(mem_wb_data)

);

endmodule