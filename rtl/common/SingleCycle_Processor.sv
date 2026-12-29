module SingleCycle_Processor(input logic clk, reset, output logic [31:0] PCO, ALUResult, WriteData);
logic [31:0] PC,ImmExt;
logic [31:0] RD,RD1,RD2,RData;
logic PCSrc,MemWrite,branch,jump,ALUSrc,RegWrite,zf;
logic [2:0] ALUCtrl;
logic [1:0] ImmSrc,ResultSrc;
logic [31:0] ALUB,WD3;
always_ff @(posedge clk) begin
  if(reset==1) PC<=0;
  else begin
    if(PCSrc==0)
    PC<=PC+4;
  if(PCSrc==1) PC<=PC+ImmExt;
  end
end
assign PCO=PC;
InstructionMemory m1(PC,RD);
decoder d1(RD[6:0],RD[14:12],RD[30],zf,PCSrc,MemWrite,branch,jump,ALUCtrl,ALUSrc,RegWrite,ImmSrc,ResultSrc);
RegisterFile rf(RD[19:15],RD[24:20],RD[11:7],WD3,RegWrite,clk,RD1,RD2);
assign WriteData=RD2;
Extend e(RD[31:7],ImmSrc,ImmExt);
assign ALUB = ALUSrc ? ImmExt : RD2;
alu a(RD1,ALUB,ALUCtrl,ALUResult,zf);
DataMemory d(ALUResult,RD2,clk,MemWrite,RData);
always_comb begin
  if(ResultSrc==2'b00) WD3=ALUResult;
 else if(ResultSrc==2'b01) WD3=RData;
  else WD3=PC+4;
end
endmodule

