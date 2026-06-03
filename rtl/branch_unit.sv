`timescale 1ns/1ps

module branch_unit(

    input  logic [31:0] rs1_data,
    input  logic [31:0] rs2_data,

    output logic branch_taken

);

assign branch_taken = (rs1_data == rs2_data);

endmodule