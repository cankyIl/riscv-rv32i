module alu(input logic [31:0] a, b, input logic [3:0] op,output logic [31:0] o,output logic zf);
  typedef enum logic [3:0]{
    ADD = 4'b0,
    SUB = 4'b0001,
    AND=4'b0010,
    OR=4'b0011,
    XOR=4'b0100,
    SLL=4'b0101,
    SRA=4'b0110,
    SLT=4'b0111,
    SLTU=4'b1000,
    SRL=4'b1001
    } alu_op_t;
always_comb
  begin
    if(op==ADD)
      o = a+b;
    else if(op ==SUB)
      o=a + ~b +1;
    else if(op==AND)
      o=a&b;
    else if(op==OR)
      o=a|b;
    else if (op==XOR)
      o=a^b;
    else if(op==SLL)
      o=a<<b[4:0];
    else if(op==SRL)
      o=a>>b[4:0];
    else if(op==SRA)
      o=$signed(a)>>>b[4:0];
    else if(op==SLTU)
      o = {31'b0,a<b};
    else if(op==SLT)
      o = {31'b0,$signed(a)<$signed(b)};
    else o=32'b0;
    zf=(o==0);
  end
  endmodule


