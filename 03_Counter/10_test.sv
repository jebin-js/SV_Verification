`include "environment.sv"

program test (inter vif); 
  
  environment env; 
  
  initial begin
    
    env = new(vif);
    
    env.gen.repeat_count = 5; 
    env.run();
    
    wait(env.gen.ge_done.triggered);
    
    #20;
  
  end 

endprogram
