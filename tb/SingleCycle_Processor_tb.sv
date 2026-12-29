module SingleCycle_Processor_tb();
logic clk,reset;
logic [31:0] PCO,ALUResult,WriteData;
SingleCycle_Processor dut(clk,reset,PCO,ALUResult,WriteData);
always #2 clk=~clk;
initial begin
  $monitor("%b :,%b,%d,%d,%d",clk,reset,PCO,ALUResult,WriteData);
  clk=0;
  reset=1;
  repeat(2) @(negedge clk);
  reset=0;
  repeat(7) @(negedge clk);
if(dut.d.mem[0]!==12) $display("Fail: expected 12 got %0d",dut.d.mem[0]);
else $display("Pass");
if (dut.rf.rf[6] !== 32) $display("Fail: x6 expected 32 got %0d", dut.rf.rf[6]);
else $display("x6 Pass");
end
initial #40 $finish;
endmodule
