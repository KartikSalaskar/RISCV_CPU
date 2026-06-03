`timescale 1ns/1ps

module tb_dmem;

logic clk;
logic mem_write;

logic [31:0] addr;
logic [31:0] write_data;
logic [31:0] read_data;

dmem dut(
    .clk(clk),
    .mem_write(mem_write),
    .addr(addr),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    mem_write = 1;
    addr = 32'd0;
    write_data = 32'd100;

    #10;

    mem_write = 0;

    #1;

    $display("Memory[0] = %0d", read_data);

    $finish;

end

endmodule