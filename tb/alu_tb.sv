module alu_tb();
logic [31:0]a,b,o;
logic [3:0] op;
ALU a1(.a(a),.b(b),.op(op),.o(o));
initial begin
a=32'b0;
b='1;
op = 4'b0000; #1
$display("%b,%b,%b",a,b,o);
$finish;
end
endmodule

