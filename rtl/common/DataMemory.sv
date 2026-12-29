module DataMemory(input logic [31:0] A, WD, input logic clk,WE,output logic [31:0] RD);
logic [31:0] mem [63:0];
assign RD=mem[A/4];
always_ff @(posedge clk) begin
  if(WE==1) mem[A/4]<=WD; 
end
endmodule
