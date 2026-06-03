`timescale 1ns/1ps

module tb_branch_unit;

logic [31:0] rs1_data;
logic [31:0] rs2_data;

logic branch_taken;

branch_unit dut(
    .rs1_data(rs1_data),
    .rs2_data(rs2_data),
    .branch_taken(branch_taken)
);

initial begin

    rs1_data = 32'd5;
    rs2_data = 32'd5;
    #1;

    $display("5 == 5 -> %0d", branch_taken);

    rs1_data = 32'd5;
    rs2_data = 32'd10;
    #1;

    $display("5 == 10 -> %0d", branch_taken);

    $finish;

end

endmodule