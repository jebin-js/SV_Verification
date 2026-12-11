interface inter (input logic clk);
  
  logic rst;
  logic [3:0] count;
  
  clocking cb @(posedge clk);
    
    default input #1step output #0;
    
    output rst;
    
    input count;
    
  endclocking
  
  modport dut (input rst, input clk, output count);
  modport tst(input clk, input count, output rst);
  modport moni(input clk, input rst, input count);
  modport tb (clocking cb, input rst, input count);
    
endinterface
