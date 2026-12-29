module prefix_pipe2_tb();
logic [3:0] A,B,out; logic clk,cout; logic[4:0] fin;
prefix_pipe p1(.a(A),.b(B),.o3({cout,out}),.clk(clk));
always #2 clk = ~clk;
initial begin
  clk=0;
A=4'd2;
B=4'd3;
#3;
A=4'b1111;
B=4'b1111;
#4;
A=4'b1111;
B=4'b0;
#3;
/*A=4'b1110;
B=4'b1111;*/
end
initial #40 $finish;
assign fin ={cout,out};
initial begin
  $monitor("time = ",$time, ,"A = %d,B = %d,output = %d,cout = %d,clk=%b",A,B,fin,cout,clk);
end
always @* begin
  $display("time = ", $time, ,"Adder input A= %d, adder input B = %d, adder output o = %d, adder cout = %b",
    p1.p1.A, p1.p1.B,p1.p1.out,p1.p1.cout);
end
endmodule
