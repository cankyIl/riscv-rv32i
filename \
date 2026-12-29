module InstructionMemory_tb();
 logic [31:0] A,RD;
 InstructionMemory m(A,RD);
 initial begin
   $monitor("%h,%h",A,RD);
   A=0;
   #1;
   if(RD!==32'h00500093) $display("Fail A=%0d expected 00500093 got %h",A,RD);
   A=4;
   #1;
  if(RD!==32'h00700113) $display("Fail A=%0d expected 00700113 got %h",A,RD);
  A=8;
  #1;
  if(RD!==32'h002081b3) $display("Fail A=%0d expected 002081b3 got %h",A,RD);
  A=12;
  #1;
  if(RD!==32'h00302023) $display("Fail A=%0d expected 00302023 got %h",A,RD);
end
endmodule
