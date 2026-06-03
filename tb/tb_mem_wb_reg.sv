`timescale 1ns/1ps

module tb_mem_wb_reg;

logic clk;
logic reset;

logic [31:0] write_data_in;
logic [31:0] write_data_out;

mem_wb_reg dut(
    .clk(clk),
    .reset(reset),
    .write_data_in(write_data_in),
    .write_data_out(write_data_out)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    reset = 1;
    #10;

    reset = 0;

    write_data_in = 32'd100;

    #10;

    $display("Writeback Data = %0d", write_data_out);

    $finish;

end

endmodule