module prefix_32_tb();
logic [31:0] A,B,out; logic clk,cout; logic[32:0] fin;
prefix_32b p1(.A(A),.B(B),.out(out),.cout(cout),.clk(clk));
always #2 clk = ~clk;
initial begin
  clk=0;
A=32'd2;
B=32'd3;
#3;
A=32'd5200;
B=32'd6975;
#3;
A=32'd11273;
B=32'd2000;
#3;
/*A=4'b1110;
B=4'b1111;*/
end
initial #40 $finish;
assign fin ={cout,out};
initial begin
  $monitor("time = ",$time, ,"A = %d,B = %d,output = %d,cout = %d,clk=%b",A,B,fin,cout,clk);
end
/*always @* begin
  $display("time = ", $time, ,"Adder input A= %d, adder input B = %d, adder output o = %d, adder cout = %b",
    p1.p1.A, p1.p1.B,p1.p1.out,p1.p1.cout);
end*/
endmodule
