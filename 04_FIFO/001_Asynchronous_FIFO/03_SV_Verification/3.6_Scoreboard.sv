class fifo_scoreboard;
  
  fifo_transaction trans;
  mailbox montoscr;
  event scr_done;
  bit [7:0] expected_queue[$];
  
  function new(mailbox montoscr, event scr_done);
    
    this.montoscr = montoscr;
    this.scr_done = scr_done;
    
  endfunction
  
  
    task fifo_score();

    forever begin

        montoscr.get(trans);

        // Check end of test
        if (trans.end_of_test)
            break;

        // Write operation
        if (trans.wr_en) begin

            expected_queue.push_back(trans.data_in);

            $display("[SCOREBOARD] WRITE: Data = %0d",
                     trans.data_in);

        end

        // Read operation
        else if (trans.rd_en) begin

            if (expected_queue.size() == 0) begin

                $error("[SCOREBOARD] ERROR: Queue is empty");

            end

            else begin

                if (trans.data_out == expected_queue[0]) begin

                    $display("[SCOREBOARD] PASS: Expected = %0d, Actual = %0d",
                             expected_queue[0], trans.data_out);

                end

                else begin

                    $error("[SCOREBOARD] FAIL: Expected = %0d, Actual = %0d",
                           expected_queue[0], trans.data_out);

                end

                void'(expected_queue.pop_front());

            end

        end

    end

    -> scr_done;

endtask
endclass
