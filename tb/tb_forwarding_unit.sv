`timescale 1ns/1ps

module tb_forwarding_unit;

logic [4:0] id_ex_rs1;
logic [4:0] id_ex_rs2;

logic [4:0] ex_mem_rd;
logic [4:0] mem_wb_rd;

logic ex_mem_regwrite;
logic mem_wb_regwrite;

logic [1:0] forward_a;
logic [1:0] forward_b;

forwarding_unit dut(

    .id_ex_rs1(id_ex_rs1),
    .id_ex_rs2(id_ex_rs2),

    .ex_mem_rd(ex_mem_rd),
    .mem_wb_rd(mem_wb_rd),

    .ex_mem_regwrite(ex_mem_regwrite),
    .mem_wb_regwrite(mem_wb_regwrite),

    .forward_a(forward_a),
    .forward_b(forward_b)

);

initial begin

    id_ex_rs1 = 5'd1;
    id_ex_rs2 = 5'd2;

    ex_mem_rd = 5'd1;
    mem_wb_rd = 5'd0;

    ex_mem_regwrite = 1;
    mem_wb_regwrite = 0;

    #1;

    $display("ForwardA=%b", forward_a);
    $display("ForwardB=%b", forward_b);

    $finish;

end

endmodule