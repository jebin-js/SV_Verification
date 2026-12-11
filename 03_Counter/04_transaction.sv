class transaction;
  
  logic rst;
  logic [3:0] count;
  
  function void display(string name);
    
    $display("\t %s Output:", name);
    $display("\t Reset = %0d || Counter output = %0d :[time=%0t]", rst, count, $time);
    
  endfunction
  
endclass
