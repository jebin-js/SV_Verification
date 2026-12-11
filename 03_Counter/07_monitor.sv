class monitor;
  
  
  transaction trans;
  mailbox montoscr;
  
  virtual inter.tb vif;
  
  event dr_done;
  event mo_done;
  
  function new(mailbox montoscr, virtual inter.tb vif, event dr_done, event mo_done);
    
    this.montoscr = montoscr;
    this.vif = vif;
    this.dr_done = dr_done;
    this.mo_done = mo_done;
    
  endfunction
  
  task main();
    
    forever begin
      
      @dr_done;
      
      trans = new();
        $display("[%0t] MONITOR: raw vif.count=%0d, vif.cb.count=%0d", $time, vif.count, vif.cb.count);
      
      trans.rst <= vif.rst;
      trans.count <= vif.cb.count;
      
      montoscr.put(trans);
      
      trans.display("Monitor");
      
      
      ->mo_done;
      
    end
    
  endtask
  
endclass
  
