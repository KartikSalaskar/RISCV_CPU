`timescale 1ns/1ps

module tb_writeback;

logic clk;
logic we;

logic [4:0] rs1;
logic [4:0] rs2;
logic [4:0] rd;

logic [31:0] write_data;

logic [31:0] read_data1;
logic [31:0] read_data2;

register_file dut(
    .clk(clk),
    .we(we),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    we  = 1;

    // Write 15 into x3
    rd = 5'd3;
    write_data = 32'd15;

    #10;

    we = 0;

    rs1 = 5'd3;

    #1;

    $display("x3 = %0d", read_data1);

    $finish;

end

endmodule