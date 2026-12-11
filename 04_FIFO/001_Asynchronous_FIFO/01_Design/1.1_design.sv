`include "interface.sv"
`include "write_pointer.sv"
`include "read_pointer.sv"
`include "sync_w2r.sv"
`include "sync_r2w.sv"
`include "fife_memory.sv"
`include "full_empty_logic.sv"


module async_fifo(asyfifo_inter inter);

    // Write pointer
    write_pointer u_write_pointer (
        .inter(inter)
    );

    // Read pointer
    read_pointer u_read_pointer (
        .inter(inter)
    );

    // Write pointer synchronization into read domain
    sync_w2r u_sync_w2r (
        .inter(inter)
    );

    // Read pointer synchronization into write domain
    sync_r2w u_sync_r2w (
        .inter(inter)
    );

    // FIFO memory
    fifo_memory u_fifo_memory (
        .inter(inter)
    );

    // Full and empty flag generation
    full_empty_logic u_full_empty_logic (
        .inter(inter)
    );

endmodule
