module DataMemory_tb();
logic [31:0] A,WD,RD;
logic clk,WE;
always #2 clk = ~clk;
DataMemory dut(A,WD,clk,WE,RD);
initial begin
  $monitor("%b :,%d,%d,%b,%d",clk,A,WD,WE,RD);
  clk=0;
 A=32'd5;
#1;
WE=1;
WD=32'd6;
#4;
WE=0;
WD=32'd8;
@(negedge clk);
WE=1;
A=32'd0;
WD=32'd6;
@(negedge clk);
A=32'd4;
WD=32'd9;
@(negedge clk);
WE=0;
A=32'd0;

end
initial #40 $finish;
endmodule
