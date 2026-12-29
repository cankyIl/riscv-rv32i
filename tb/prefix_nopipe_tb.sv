module prefix_pipe_tb();
logic [3:0] A,B,out; logic clk,cout; logic[4:0] fin;
prefix_pipe p1(.a(A),.b(B),.o3({cout,out}),.clk(clk));
always #5 clk = ~clk;
initial begin
  clk=0;
A=4'd2;
B=4'd3;
#1;
A=4'b1111;
B=4'b1111;
#1;
/*A=4'b1111;
B=4'b0;
#1
A=4'b1110;
B=4'b1111;*/
end
initial #40 $finish;
assign fin ={cout,out};
initial begin
  $monitor("time = ",$time, ,"%d,%d,%d,%d",A,B,fin,cout);
end
endmodule
