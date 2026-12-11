`include "transaction.sv"
`include "generator.sv" 
`include "driver.sv" 
`include "monitor.sv"
`include "scoreboard.sv"
class environment; 
  virtual inter vif;
  
  generator gen;
  driver dri;
  monitor mon; 
  scoreboard scr;
  
  mailbox gentodri; 
  mailbox montoscr; 
  
  event ge_done;
  event dr_done; 
  event mo_done; 
  event sr_done; 
  
  function new(virtual inter vif);
    this.vif = vif; 
    
    gentodri = new();
    montoscr = new();
    
    gen = new(gentodri, vif, ge_done);
    dri = new(gentodri, vif, dr_done); 
    mon = new(montoscr, vif, dr_done, mo_done); 
    scr = new(montoscr, mo_done, sr_done);
  
  endfunction 
  
  task run();
    
    dri.reset();
    fork 
      
      gen.main();
      dri.main(); 
      mon.main();
      scr.main();
    
    join 
  
  endtask 

endclass
