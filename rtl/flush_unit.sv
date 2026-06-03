`timescale 1ns/1ps

module flush_unit(

    input logic branch_taken,

    output logic flush

);

assign flush = branch_taken;

endmodule