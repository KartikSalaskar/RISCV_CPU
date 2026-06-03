`timescale 1ns/1ps

module tb_pc;

logic clk;
logic rst;
logic [31:0] pc_out;

pc dut(
    .clk(clk),
    .rst(rst),
    .pc_out(pc_out)
);

always #5 clk = ~clk;

initial begin
    $monitor("time=%0t pc=%0d",$time,pc_out);

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    #100;

    $finish;
end

endmodule