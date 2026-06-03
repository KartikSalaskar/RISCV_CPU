`timescale 1ns/1ps

module imem(
    input  logic [31:0] addr,
    output logic [31:0] instr
);

logic [31:0] mem [0:15];

initial begin
    mem[0] = 32'h06400093; // addi x1,x0,100
    mem[1] = 32'h00102023; // sw x1,0(x0)
    mem[2] = 32'h00002103; // lw x2,0(x0)
    mem[3] = 32'h00000013; // nop

end

assign instr = mem[addr[5:2]];

endmodule