class fifo_transaction;
  
  rand bit [7:0] data_in;
  rand bit wr_en;
  rand bit rd_en;
  bit [7:0] data_out;
  bit full;
  bit empty;
  bit end_of_test;
  
  constraint fifo_cons {
    
    data_in inside {[10:200]};
      !(wr_en && rd_en);
    
  }
  
  
  function void display (string name);
    
    $display("---------------------%s\t-------------------------------", name);
    $display("DATA_IN = %0d", data_in);
    $display("WR_EN   = %0b", wr_en);
    $display("RD_EN   = %0b", rd_en);
    $display("DATA_OUT= %0d", data_out);
    $display("FULL    = %0b", full);
    $display("EMPTY   = %0b", empty);
    
    
  endfunction
  
endclass
  
