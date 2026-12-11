class generator;
  
  transaction trans;
  mailbox gentodri;
  virtual inter vif;
  
  int repeat_count;
  event ge_done;
  
  function new(mailbox gentodri, virtual inter vif, event ge_done);
    
    this.gentodri = gentodri;
    this.vif = vif;
    this.ge_done = ge_done;
    
  endfunction
  
  task main();
    
    repeat(repeat_count)
      begin
        
        @vif.cb;
        
        trans = new();
        
        if(!trans.randomize())
          $error(1, "GENERATOR: Transaction randomization failed");
        
        gentodri.put(trans);
        
        trans.display("Generator");
        
      end
    -> ge_done;
    
  endtask
  
endclass
