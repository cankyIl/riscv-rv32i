
module prefix_wpipe(input logic [3:0] A,B,input logic clk,output logic [3:0] out,output logic cout);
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
logic [9:0] N;
ff #(9) f1({G_10,G_21,P_21,G_32,P_32,P,G[0]},clk,N);
always_comb begin
G_20 = N[8] | (N[7] & N[9]);
G_30 = N[6] | (N[0]&N[9]);
//end of stg 3
out[0]=N[1];
out[1] = N[2]^N[0];
out[2]=N[3]^N[9];
out[3]=N[4]^G_20;
cout = G_30;
end
endmodule

