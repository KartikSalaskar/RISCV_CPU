`timescale 1ns/1ps

module tb_regfile;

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
    we  = 0;

    rs1 = 0;
    rs2 = 0;

    #10;

    we = 1;
    rd = 5'd1;
    write_data = 32'd5;

    #10;

    rd = 5'd2;
    write_data = 32'd10;

    #10;

    we = 0;

    rs1 = 5'd1;
    rs2 = 5'd2;

    #10;

    $display("x1 = %0d", read_data1);
    $display("x2 = %0d", read_data2);

    $finish;

end

endmodule