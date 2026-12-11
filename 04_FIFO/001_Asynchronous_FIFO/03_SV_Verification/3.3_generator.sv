class fifo_generator;
  
  fifo_transaction trans;
  mailbox gentodri;
  event ge_done;
  
  
  function new(mailbox gentodri, event ge_done);
    
    this.gentodri = gentodri;
    this.ge_done = ge_done;
    
  endfunction
  
  
  task fifo_gen();
    
    repeat (10) begin
      
      trans = new();
      
      if(!trans.randomize())
        $error("Randomization failed");
      
      gentodri.put(trans);
      
      trans.display("Generator");
      

      end
    
  -> ge_done;
     
    
  endtask
  
endclass
    
    
