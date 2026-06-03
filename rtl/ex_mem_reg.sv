`timescale 1ns/1ps

module ex_mem_reg(

    input logic clk,
    input logic reset,

    input logic [31:0] alu_result_in,

    output logic [31:0] alu_result_out

);

always_ff @(posedge clk) begin

    if(reset)
        alu_result_out <= 32'd0;
    else
        alu_result_out <= alu_result_in;

end

endmodule