module decoder_tb();
logic [6:0] op;
logic[2:0] funct3,ALUCtrl;
logic funct7b5,zf,PCSrc,MemWrite,branch,jump,ALUSrc,RegWrite;
logic [1:0] ImmSrc,ResultSrc;

decoder d(op,funct3,funct7b5,zf,PCSrc,MemWrite,branch,jump,ALUCtrl,ALUSrc,RegWrite,ImmSrc,ResultSrc);
initial begin
$monitor("%b,%b,%b,%b,%b,%b,%b,%b,%b", RegWrite,ImmSrc,ALUSrc,MemWrite,ResultSrc,branch,jump,ALUCtrl,PCSrc);
op= 7'b0000011;
funct3=2'b00;
funct7b5=0;
#1;
op =7'b1100011;
zf=0;
#1;
zf=1;
#1;
op=7'b0100011;
#1;
op=7'b0110011;
funct3=3'b000;
funct7b5=0;
#1;
funct7b5=1;
#1;
funct7b5=0;
funct3=3'b010;
#1;
funct3=3'b110;
#1;
funct3=3'b111;
#1;
op=7'b0010011;
funct3=3'b000;
funct7b5=1;
#1;
funct3=3'b111;
#1;
funct3=3'b110;
#1;
funct3=3'b010;
#1;
op=7'b1101111;
end
endmodule

