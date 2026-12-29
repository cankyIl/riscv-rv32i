module InstructionMemory(input logic [31:0] A, output [31:0] RD);
logic [31:0] mem [0:63];
initial $readmemh("program.hex", mem);
assign RD =mem[A/4];
endmodule
