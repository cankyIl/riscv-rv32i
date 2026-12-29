module RegisterFile(input logic [4:0] A1,A2,A3,input logic [31:0] WD3,
  input logic WE3,input clk,output logic [31:0] RD1,RD2);
logic [31:0] rf[31:0];
always_comb begin
RD1=(A1==0)?0:rf[A1];
  RD2=(A2==0)?0:rf[A2];
end
always_ff @(posedge clk) begin
  if(WE3==1) rf[A3]<=WD3;
end
endmodule
