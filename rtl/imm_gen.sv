`timescale 1ns/1ps

module imm_gen(

    input  logic [31:0] instr,
    output logic [31:0] imm

);

always_comb begin

    case(instr[6:0])

        // I-Type
        7'b0010011:
            imm = {{20{instr[31]}}, instr[31:20]};

        default:
            imm = 32'd0;

    endcase

end

endmodule