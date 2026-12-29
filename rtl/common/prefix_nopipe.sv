
module prefix_nopipe(input logic [3:0] A,B,output logic [3:0] out,output logic cout);
logic [3:0] G,P; logic G_10,G_21,P_21,G_20,G_32,P_32,G_30;
always_comb begin
G =A&B;
P=A^B;
//end of stg 1
G_10 = G[1] | (P[1]&G[0]);
G_21 = G[2] | (P[2]&G[1]);
P_21 = P[2]&P[1];
G_32 = G[3] | (P[3]&G[2]);
P_32 = P[3]&P[2];
//end of stg 2
end
always_comb begin
G_20 = G_21 | (P_21 & G_10);
G_30 = G_32 | (P_32&G_10);
//end of stg 3
out[0]=P[0];
out[1] = P[1]^G[0];
out[2]=P[2]^G_10;
out[3]=P[3]^G_20;
cout = G_30;
end
endmodule

