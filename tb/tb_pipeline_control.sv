`timescale 1ns/1ps

module tb_pipeline_control;

logic stall;

logic pc_write;
logic if_id_write;
logic insert_bubble;

pipeline_control dut(

    .stall(stall),

    .pc_write(pc_write),
    .if_id_write(if_id_write),
    .insert_bubble(insert_bubble)

);

initial begin

    stall = 1'b1;
    #1;

    $display("PC_WRITE      = %0d", pc_write);
    $display("IF_ID_WRITE   = %0d", if_id_write);
    $display("INSERT_BUBBLE = %0d", insert_bubble);

    $finish;

end

endmodule