`timescale 1ns/1ps

module tb_flush_unit;

logic branch_taken;
logic flush;

flush_unit dut(

    .branch_taken(branch_taken),
    .flush(flush)

);

initial begin

    branch_taken = 1'b1;

    #1;

    $display("FLUSH = %0d", flush);

    $finish;

end

endmodule