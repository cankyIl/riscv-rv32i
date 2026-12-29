module decoder(input logic [6:0] op,input logic [2:0] funct3, input logic funct7b5,zf, output logic PCSrc,MemWrite,branch,
jump,output logic [2:0] ALUCtrl,output logic ALUSrc,RegWrite,output logic [1:0] ImmSrc,ResultSrc);
logic [1:0] ALUOp;
always_comb begin
RegWrite=0;
ImmSrc=2'b00;
ALUSrc=0;
MemWrite=0;
ResultSrc=2'b00;
PCSrc=0;
ALUCtrl=0;
branch=0;
jump=0;
ALUOp=2'b00;
if(op==7'b0000011) begin
  RegWrite =1;  
  ALUSrc=1;
  ResultSrc=2'b01;
end
if(op==7'b0100011) begin
  ImmSrc=2'b01;
  ALUSrc=1;
  MemWrite=1;
end
if(op==7'b0110011) begin
  RegWrite=1;
  ALUOp=2'b10;
end
if(op==7'b1100011) begin
  ImmSrc=2'b10;
  ALUOp=2'b01;
  branch=1;
end
if(op==7'b0010011) begin
  RegWrite=1;
  ALUSrc=1;
  ALUOp=2'b10;
end
if(op==7'b1101111) begin
  RegWrite=1;
  ImmSrc=2'b11;
  ResultSrc=2'b10;
  jump=1;
end
if(ALUOp==2'b00) begin
  ALUCtrl=3'b000;
end
if(ALUOp==2'b01) begin
  ALUCtrl=3'b001;
end
if(ALUOp==2'b10) begin
  if(funct3==3'b000) begin
    if(funct7b5==1 & op[5]==1) begin
      ALUCtrl=3'b001;
    end else begin
      ALUCtrl=3'b000;
    end
  end
  if(funct3==3'b010) ALUCtrl=3'b111;
  if(funct3==3'b110) ALUCtrl=3'b011;
  if(funct3==3'b111) ALUCtrl=3'b010;
end
if((zf==1 & branch==1)| jump==1) PCSrc=1; 
end
endmodule
