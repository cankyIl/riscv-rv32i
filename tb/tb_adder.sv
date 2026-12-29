module tb_adder();
logic [1:0]o;logic a,b;
adder a1(o,a,b);
initial begin
a=0;
b=1; #1
$display("%b,%b,%b", o,a,b);
end
endmodule
