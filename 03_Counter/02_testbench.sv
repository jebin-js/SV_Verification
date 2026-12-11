`include "test.sv"
`include "interface.sv"

module testbench();
  
  logic clk;
  
  inter vif(clk);
  test t(vif);
  
 
  counter dut(.clk(vif.clk), .rst(vif.rst), .count(vif.count));
  
  initial begin
    
    clk = 0;
    forever #5 clk = ~clk;
  end
  
  initial begin
    $dumpfile("counter_waveform.vcd");
    $dumpvars(0);
  end
  
  //initial begin
  //$monitor("time=%0t clk=%b rst=%b count=%0d", $time, clk, vif.rst, vif.count);
//end
  
endmodule
