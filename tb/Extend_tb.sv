module Extend_tb();
logic [31:0] instr;
logic [1:0] ImmSrc;
logic [31:0] ImmExt;
logic signed [31:0] SImmExt;
Extend e(instr[31:7],ImmSrc,ImmExt);
assign SImmExt = ImmExt;
initial begin
  $monitor("%h,%b,%d",instr,ImmSrc,SImmExt);
  instr=32'h00500113;
  ImmSrc=2'b00;
  #1;
  instr=32'hFFC4A303;
  #1;
  instr=32'h0064A423;
  ImmSrc=2'b01;
  #1;
  instr=32'hFE64AE23;
  #1;
  instr=32'h004200E3;
  ImmSrc=2'b10;
  #1;
  instr=32'hFE420AE3;
  #1;
  instr=32'h001000EF;
  ImmSrc=2'b11;
  #1;
  instr=32'hFFDFF06F;
end
endmodule
