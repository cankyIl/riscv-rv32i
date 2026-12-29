
module prefix_wpipe(input logic [31:0] A,B,input logic clk,output logic [31:0] out,output logic cout);
logic [31:0] G,P,G_S1,P_S1,G_S2,P_S2,G_S3,P_S3,G_S4,P_S4,G_S5,P_S5;
always_comb begin
G =A&B;
P=A^B;
end
//end of stg 0
always_comb begin
  G_S1[0]=G[0];
  P_S1[0]=P[0];
  for(int i =1;i<32;i++) begin
    G_S1[i] = G[i] | (P[i]&G[i-1]);
    P_S1[i] = P[i]&P[i-1];
  end
end
//end of stg 1
always_comb begin
  G_S2[0]=G_S1[0];
  G_S2[1]=G_S1[1];
  P_S2[0]=P_S1[0];
  P_S2[1]=P_S1[1];
  for(int i=2;i<32;i++) begin
    G_S2[i] = G_S1[i] | (P_S1[i] & G_S1[i-2]);
    P_S2[i] = P_S1[i]&P_S1[i-2];
  end
end
//end of stg 2
always_comb begin
  for(int i=0;i<4;i++) begin
    G_S3[i] = G_S2[i];
    P_S3[i]=P_S2[i];
  end
  for(int i =4;i<32;i++) begin
    G_S3[i] = G_S2[i] | (P_S2[i] &G_S2[i-4]);
    P_S3[i] = P_S2[i]&P_S2[i-4];
  end
end
//end of stg 3
always_comb begin
  for(int i =0;i<8;i++) begin
    G_S4[i] = G_S3[i];
    P_S4[i] = P_S3[i];
  end
  for(int i=8;i<32;i++) begin
    G_S4[i] = G_S3[i] | (P_S3[i]&G_S3[i-8]);
    P_S4[i]=P_S3[i]&P_S3[i-8];
  end
end
always_comb begin
  for(int i=0;i<16;i=i+1) begin
    G_S5[i]=G_S4[i];
    P_S5[i]=P_S4[i];
  end
  for(int i=16;i<32;i++) begin
    G_S5[i]=G_S4[i] | (P_S4[i]&G_S4[i-16]);
    P_S5[i]=P_S4[i]&P_S4[i-16];
  end
end
//final stg
always_comb begin
  out = P ^ {G_S5[30:0], 1'b0};
  cout = G_S5[31];
end
endmodule

