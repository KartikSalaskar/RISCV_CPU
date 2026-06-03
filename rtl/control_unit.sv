`timescale 1ns/1ps

module control_unit(

    input  logic [6:0] opcode,
    input  logic [2:0] funct3,
    input  logic [6:0] funct7,

    output logic [3:0] alu_sel,
    output logic reg_write,
    output logic alu_src,
    output logic mem_write,
    output logic mem_read

);

always_comb begin

    alu_sel   = 4'd0;
    reg_write = 1'b0;
    alu_src   = 1'b0;
    mem_write = 1'b0;
    mem_read  = 1'b0;

    case(opcode)

        // R-Type
        7'b0110011: begin

            reg_write = 1'b1;
            alu_src   = 1'b0;

            case({funct7, funct3})

                {7'b0000000,3'b000}: alu_sel = 4'd0; // ADD
                {7'b0100000,3'b000}: alu_sel = 4'd1; // SUB
                {7'b0000000,3'b111}: alu_sel = 4'd2; // AND
                {7'b0000000,3'b110}: alu_sel = 4'd3; // OR

                default: alu_sel = 4'd0;

            endcase

        end

        // ADDI
        7'b0010011: begin

            reg_write = 1'b1;
            alu_src   = 1'b1;
            alu_sel   = 4'd0;

        end

        // SW
        7'b0100011: begin

            mem_write = 1'b1;
            alu_src   = 1'b1;
            alu_sel   = 4'd0;

        end

        // LW
        7'b0000011: begin

            reg_write = 1'b1;
            mem_read  = 1'b1;
            alu_src   = 1'b1;
            alu_sel   = 4'd0;

        end

        default: begin

            alu_sel   = 4'd0;
            reg_write = 1'b0;
            alu_src   = 1'b0;
            mem_write = 1'b0;
            mem_read  = 1'b0;

        end

    endcase

end

endmodule