class driver;
  
  transaction trans;
  mailbox gentodri;
  virtual inter.tb vif;
  event dr_done;
  
  function new(mailbox gentodri, virtual inter.tb vif, event dr_done);
    
    this.gentodri = gentodri;
    this.vif = vif;
    this.dr_done = dr_done;
    
  endfunction
  
task reset();
  $display("[%0t] DRIVER: reset() started", $time);
  vif.cb.rst <= 0;
  @vif.cb;
  $display("[%0t] DRIVER: driving rst=1 now", $time);
  vif.cb.rst <= 1;
  @vif.cb;
  $display("[%0t] DRIVER: reset() finished, rst should be 1", $time);
endtask
  
  task main();
    
    forever begin
      
      gentodri.get(trans);
      
      @vif.cb;
      
      vif.cb.rst <= trans.rst;
      
      trans.display("Driver");
      
      ->dr_done;
      
    end
   
  endtask
  
endclass
