module prefix_32b(input logic [31:0] A,B,input logic clk,output logic [31:0] out,output logic cout);
logic [31:0] G,P,G1,P1,G_S1,G_S1P,P_S1,P_S1P,G_S2,G_S2P,P_S2,P_S2P,G_S3,P_S3,G_S3P,P_S3P,G_S4,P_S4,G_S4P,P_S4P,G_S5,P_S5,G_S5P,P_S5P,P2,P3,P4,P5,P6;
always_comb begin
G =A&B;
P=A^B;
end
ff #(31) f1(.x(G),.clk(clk),.o(G1));
ff #(31) f2(.x(P),.clk(clk),.o(P1));
//end of stg 0
always_comb begin
G_S1[0]=G1[0];
P_S1[0]=P1[0];
for(int i =1;i<32;i++) begin
G_S1[i] = G1[i] | (P1[i]&G1[i-1]);
P_S1[i] = P1[i]&P1[i-1];
end
end
ff #(31) f3(.x(G_S1),.clk(clk),.o(G_S1P));
ff #(31) f4(.x(P_S1),.clk(clk),.o(P_S1P));
ff #(31) fp1(.x(P1),.clk(clk),.o(P2));
//end of stg 1
always_comb begin
G_S2[0]=G_S1P[0];
G_S2[1]=G_S1P[1];
P_S2[0]=P_S1P[0];
P_S2[1]=P_S1P[1];
for(int i=2;i<32;i++) begin
G_S2[i] = G_S1P[i] | (P_S1P[i] & G_S1P[i-2]);
P_S2[i] = P_S1P[i]&P_S1P[i-2];
end
end
ff #(31) f5(.x(G_S2),.clk(clk),.o(G_S2P));
ff #(31) f6(.x(P_S2),.clk(clk),.o(P_S2P));
ff #(31) fp2(.x(P2),.clk(clk),.o(P3));
//end of stg 2
always_comb begin
for(int i=0;i<4;i++) begin
G_S3[i] = G_S2P[i];
P_S3[i]=P_S2P[i];
end
for(int i =4;i<32;i++) begin
G_S3[i] = G_S2P[i] | (P_S2P[i] &G_S2P[i-4]);
P_S3[i] = P_S2P[i]&P_S2P[i-4];
end
end
ff #(31) f7(.x(G_S3),.clk(clk),.o(G_S3P));
ff #(31) f8(.x(P_S3),.clk(clk),.o(P_S3P));
ff #(31) fp3(.x(P3),.clk(clk),.o(P4));
//end of stg 3
always_comb begin
for(int i =0;i<8;i++) begin
G_S4[i] = G_S3P[i];
P_S4[i] = P_S3P[i];
end
for(int i=8;i<32;i++) begin
G_S4[i] = G_S3P[i] | (P_S3P[i]&G_S3P[i-8]);
P_S4[i]=P_S3P[i]&P_S3P[i-8];
end
end
ff #(31) f9(.x(G_S4),.clk(clk),.o(G_S4P));
ff #(31) f10(.x(P_S4),.clk(clk),.o(P_S4P));
ff #(31) fp4(.x(P4),.clk(clk),.o(P5));
always_comb begin
for(int i=0;i<16;i=i+1) begin
G_S5[i]=G_S4P[i];
P_S5[i]=P_S4P[i];
end
for(int i=16;i<32;i++) begin
G_S5[i]=G_S4P[i] | (P_S4P[i]&G_S4P[i-16]);
P_S5[i]=P_S4P[i]&P_S4P[i-16];
end
end
ff #(31) f11(.x(G_S5),.clk(clk),.o(G_S5P));
ff #(31) f12(.x(P_S5),.clk(clk),.o(P_S5P));
ff #(31) fp5(.x(P5),.clk(clk),.o(P6));
//final stg
always_comb begin
out = P6 ^ {G_S5P[30:0], 1'b0};
cout = G_S5P[31];
end
endmodule

