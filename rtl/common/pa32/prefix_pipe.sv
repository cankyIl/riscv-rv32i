module prefix_pipe(input [31:0] a,b,input clk, output [32:0] o3);
logic [31:0] o1,o2;
  ff #(31) f1(.x(a),.clk(clk),.o(o1)); 
  //I think
ff #(31) f2(.x(b),.clk(clk),.o(o2));
logic [3:0] out;
logic cout;
prefix_wpipe p1(.A(o1),.B(o2),.out(out),.cout(cout),.clk(clk));  //Same here.
  ff #(32) f3(.x({cout,out}),.clk(clk),.o(o3)); 


endmodule


module ff#(parameter N=1)
          (input logic [N:0]x,input clk,output logic[N:0] o);
          always_ff @(posedge clk) begin
  o<=x;
end
  endmodule

  // You might want to parameterize it. Dont hardcode the width to 3. Make it
    // a parameter P. In that case you can instantiate 4 flop by doing ff #(3)
    // Similarly you can do 5 bit flop by doing ff #(4) 
