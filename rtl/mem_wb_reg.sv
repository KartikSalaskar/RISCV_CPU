`timescale 1ns/1ps

module mem_wb_reg(

    input logic clk,
    input logic reset,

    input logic [31:0] write_data_in,

    output logic [31:0] write_data_out

);

always_ff @(posedge clk) begin

    if(reset)
        write_data_out <= 32'd0;
    else
        write_data_out <= write_data_in;

end

endmodule