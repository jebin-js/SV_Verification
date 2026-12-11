interface asyfifo_inter(input logic wr_clk, input logic rd_clk);

    logic rst_n;
    logic wr_en;
    logic rd_en;

    logic [7:0] data_in;
    logic [7:0] data_out;

    logic full;
    logic empty;

    logic [3:0] wr_ptr_bin;
    logic [3:0] wr_ptr_gray;
    logic [3:0] rd_ptr_bin;
    logic [3:0] rd_ptr_gray;

    // Synchronized Gray-code pointers
    logic [3:0] wr_ptr_gray_sync1;
    logic [3:0] wr_ptr_gray_sync2;
    logic [3:0] rd_ptr_gray_sync1;
    logic [3:0] rd_ptr_gray_sync2;

    // Write pointer modport
    modport WR_PTR (
        input  wr_clk, rst_n, wr_en, full,
        output wr_ptr_bin, wr_ptr_gray
    );

    // Read pointer modport
    modport RD_PTR (
        input  rd_clk, rst_n, rd_en, empty,
        output rd_ptr_bin, rd_ptr_gray
    );

    // Write-to-read synchronizer
    modport SYNC_W2R (
        input  rd_clk, rst_n, wr_ptr_gray,
        output wr_ptr_gray_sync1, wr_ptr_gray_sync2
    );

    // Read-to-write synchronizer
    modport SYNC_R2W (
        input  wr_clk, rst_n, rd_ptr_gray,
        output rd_ptr_gray_sync1, rd_ptr_gray_sync2
    );

    // FIFO memory
    modport FIFO_MEM (
        input  wr_clk, rd_clk, rst_n,
        input  wr_en, rd_en, full, empty, data_in,
        input  wr_ptr_bin, rd_ptr_bin,
        output data_out
    );

    // Full/empty detection
    modport FULL_EMPTY (
        input  wr_clk, rd_clk, rst_n,
        input  wr_en, rd_en,
        input  wr_ptr_bin, wr_ptr_gray,
        input  rd_ptr_bin, rd_ptr_gray,
        input  rd_ptr_gray_sync2, wr_ptr_gray_sync2,
        output full, empty
    );

    // DUT-facing modport
    modport DUT (
        input  wr_clk, rd_clk, rst_n, wr_en, rd_en, data_in,
        output data_out, full, empty
    );

    // Testbench modport
    modport TB (
        input  wr_clk, rd_clk, data_out, full, empty,
        output rst_n, wr_en, rd_en, data_in
    );

    // Write-side testbench clocking block
    clocking wr_cb @(posedge wr_clk);
        default input #1step output #0;
        output rst_n, wr_en, data_in;
        input full;
    endclocking

    // Read-side testbench clocking block
    clocking rd_cb @(posedge rd_clk);
        default input #1step output #0;
        output rd_en;
        input data_out, empty;
    endclocking

endinterface
