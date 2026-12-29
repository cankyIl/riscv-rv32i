module RegisterFile_tb();
logic [4:0] A1,A2,A3;
logic WE3,clk;
logic [31:0] WD3,RD1,RD2;
always #2 clk=~clk;
RegisterFile rf(A1,A2,A3,WD3,WE3,clk,RD1,RD2);
initial begin
clk=0;
$monitor("%b,%b,%b,%b,%d,%d,%d",A1,A2,A3,WE3,WD3,RD1,RD2);
A3=4'd5;
WE3=1;
WD3=6;
#1;
A1=4'd5;
#3;
A3=4'd6;
WD3=4;
A2=4'd6;

end
initial #40 $finish;
endmodule
