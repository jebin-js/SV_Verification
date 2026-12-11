class fifo_monitor;

    fifo_transaction trans;
    mailbox montoscr;
    virtual asyfifo_inter vif;
    event mo_done;

    function new(
        mailbox montoscr,
        virtual asyfifo_inter vif,
        event mo_done
    );

        this.montoscr = montoscr;
        this.vif = vif;
        this.mo_done = mo_done;

    endfunction


    task fifo_moni();

        fork

            // Write monitoring process
            begin

                repeat(10) begin

                    @(posedge vif.wr_clk);

                    if (vif.wr_en && !vif.full) begin

                        trans = new();

                        trans.wr_en = 1;
                        trans.rd_en = 0;
                        trans.data_in = vif.data_in;
                        trans.full = vif.full;

                        montoscr.put(trans);

                        $display("[MONITOR] WRITE DATA = %0d",
                                 trans.data_in);

                    end

                end

            end


            // Read monitoring process
            begin

                repeat(10) begin

                    @(posedge vif.rd_clk);

                    if (vif.rd_en && !vif.empty) begin

                        @(negedge vif.rd_clk);

                        trans = new();

                        trans.wr_en = 0;
                        trans.rd_en = 1;
                        trans.data_out = vif.data_out;
                        trans.empty = vif.empty;

                       // montoscr.put(trans);

                        $display("[MONITOR] READ DATA = %0d",
                                 trans.data_out);

                    end

                end

            end

        join
      
fifo_transaction end_trans;

end_trans = new();
end_trans.end_of_test = 1;

montoscr.put(end_trans);

-> mo_done;

    endtask

endclass
