`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"

class environment;
  
  fifo_generator gen;
  fifo_driver dri;
  fifo_monitor mon;
  fifo_scoreboard scr;
  
  virtual asyfifo_inter vif;
  
  mailbox gentodri;
  mailbox montoscr;
  
  event ge_done;
  event dr_done;
  event mo_done;
  event scr_done;
  
  function new(virtual asyfifo_inter vif, event ge_done, event dr_done, event mo_done, event scr_done);
    
    this.vif = vif;
    this.ge_done = ge_done;
    this.dr_done = dr_done;
    this.mo_done = mo_done;
    this.scr_done = scr_done;
    
    gentodri = new();
    montoscr = new();
    
    gen = new (gentodri, ge_done);
    dri = new (gentodri, dr_done, vif);
    mon = new (montoscr, vif, mo_done);
    scr = new (montoscr, scr_done);
    
    
    
  endfunction
  
  
  task fifo_env();
    
    fork
      
      gen.fifo_gen();
      dri.fifo_dri();
      mon.fifo_moni();
      scr.fifo_score();
      
    join 
    
  endtask
  
endclass
