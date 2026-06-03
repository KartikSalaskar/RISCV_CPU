`timescale 1ns/1ps

module tb_hazard_detection_unit;

logic id_ex_memread;
logic [4:0] id_ex_rd;

logic [4:0] if_id_rs1;
logic [4:0] if_id_rs2;

logic stall;

hazard_detection_unit dut(

    .id_ex_memread(id_ex_memread),
    .id_ex_rd(id_ex_rd),

    .if_id_rs1(if_id_rs1),
    .if_id_rs2(if_id_rs2),

    .stall(stall)

);

initial begin

    id_ex_memread = 1'b1;
    id_ex_rd      = 5'd1;

    if_id_rs1     = 5'd1;
    if_id_rs2     = 5'd3;

    #1;

    $display("STALL = %0d", stall);

    $finish;

end

endmodule