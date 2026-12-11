`include "environment.sv"

class fifo_test;

    environment env;

    virtual asyfifo_inter vif;

    event ge_done;
    event dr_done;
    event mo_done;
    event scr_done;


    function new(virtual asyfifo_inter vif);

        this.vif = vif;

        env = new(vif, ge_done, dr_done, mo_done, scr_done);

    endfunction


    task fifo_test_run();

        $display("==================================");
        $display(" ASYNCHRONOUS FIFO TEST STARTED");
        $display("==================================");

        env.fifo_env();

        $display("==================================");
        $display(" ASYNCHRONOUS FIFO TEST COMPLETED");
        $display("==================================");

    endtask

endclass
