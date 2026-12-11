class fifo_driver;

    fifo_transaction trans;
    mailbox gentodri;
    virtual asyfifo_inter vif;
    event dr_done;

    function new(
        mailbox gentodri,
        event dr_done,
        virtual asyfifo_inter vif
    );
        this.gentodri = gentodri;
        this.dr_done = dr_done;
        this.vif = vif;
    endfunction


    task fifo_dri();

        repeat(10) begin

            gentodri.get(trans);

            if (trans.wr_en) begin

                @(negedge vif.wr_clk);

                if (!vif.full) begin
                    vif.data_in <= trans.data_in;
                    vif.wr_en <= 1;
                    vif.rd_en <= 0;
                end
                else begin
                    vif.wr_en <= 0;
                end

                @(negedge vif.wr_clk);
                vif.wr_en <= 0;

            end

            else if (trans.rd_en) begin

                @(negedge vif.rd_clk);

                if (!vif.empty) begin
                    vif.rd_en <= 1;
                    vif.wr_en <= 0;
                end
                else begin
                    vif.rd_en <= 0;
                end

                @(negedge vif.rd_clk);
                vif.rd_en <= 0;

            end
          
          trans.display("Driver");

        end

        -> dr_done;

    endtask

endclass
