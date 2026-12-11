class scoreboard;
  
  transaction trans;
  mailbox montoscr;
  event mo_done;
  event sr_done;
  
  function new (mailbox montoscr, event mo_done, event sr_done);
    
    this.montoscr = montoscr;
    this.mo_done = mo_done;
    this.sr_done = sr_done;
    
  endfunction
  
  task main();
    
    bit[3:0] expected_count;
    
    forever begin 
      
      @mo_done;
      
      montoscr.get(trans);
      
      trans.display("Scoreboard");
      
  //======================================================================    
      
      if(trans.rst == 1) begin
        
        expected_count = 0;
      end
        
        else begin
          
          expected_count = expected_count + 1;
          
        end
      
       
      if (trans.count == expected_count) begin

        $display("================================");
        $display("          TEST PASSED");
        $display("Expected Count = %0d", expected_count);
        $display("Actual Count   = %0d", trans.count);
        $display("================================");

      end
      else begin

        $display("================================");
        $display("          TEST FAILED");
        $display("Expected Count = %0d", expected_count);
        $display("Actual Count   = %0d", trans.count);
        $display("================================");

      end
  
      
      
      ->sr_done;
      
    end
    
  endtask
  
endclass
