`timescale 1ns/1ps

module id_ex_reg(

    input logic clk,
    input logic reset,

    input logic [31:0] rs1_data_in,
    input logic [31:0] rs2_data_in,
    input logic [31:0] imm_in,

    output logic [31:0] rs1_data_out,
    output logic [31:0] rs2_data_out,
    output logic [31:0] imm_out

);

always_ff @(posedge clk) begin

    if(reset) begin

        rs1_data_out <= 32'd0;
        rs2_data_out <= 32'd0;
        imm_out      <= 32'd0;

    end
    else begin

        rs1_data_out <= rs1_data_in;
        rs2_data_out <= rs2_data_in;
        imm_out      <= imm_in;

    end

end

endmodule