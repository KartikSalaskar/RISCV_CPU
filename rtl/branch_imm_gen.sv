`timescale 1ns/1ps

module branch_imm_gen(

    input  logic [31:0] instr,
    output logic [31:0] branch_imm

);

always_comb begin

    branch_imm = {
        {19{instr[31]}},
        instr[31],
        instr[7],
        instr[30:25],
        instr[11:8],
        1'b0
    };

end

endmodule