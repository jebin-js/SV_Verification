module full_empty_logic(asyfifo_inter.FULL_EMPTY inter);

    logic [3:0] wr_bin_next;
    logic [3:0] wr_gray_next;

    logic [3:0] rd_bin_next;
    logic [3:0] rd_gray_next;

    logic full_next;
    logic empty_next;

    // Calculate the next write pointer and full condition
    always_comb begin
        wr_bin_next = inter.wr_ptr_bin;

        if (inter.wr_en && !inter.full)
            wr_bin_next = inter.wr_ptr_bin + 1'b1;

        wr_gray_next = wr_bin_next ^ (wr_bin_next >> 1);

        // Full when the next write pointer is one complete
        // FIFO cycle ahead of the synchronized read pointer
        full_next =
            (wr_gray_next ==
             {~inter.rd_ptr_gray_sync2[3:2],
                inter.rd_ptr_gray_sync2[1:0]});
    end

    // Calculate the next read pointer and empty condition
    always_comb begin
        rd_bin_next = inter.rd_ptr_bin;

        if (inter.rd_en && !inter.empty)
            rd_bin_next = inter.rd_ptr_bin + 1'b1;

        rd_gray_next = rd_bin_next ^ (rd_bin_next >> 1);

        // Empty when the next read pointer equals
        // the synchronized write pointer
        empty_next = (rd_gray_next == inter.wr_ptr_gray_sync2);
    end

    // Register full in the write clock domain
    always_ff @(posedge inter.wr_clk or negedge inter.rst_n) begin
        if (!inter.rst_n)
            inter.full <= 1'b0;
        else
            inter.full <= full_next;
    end

    // Register empty in the read clock domain
    always_ff @(posedge inter.rd_clk or negedge inter.rst_n) begin
        if (!inter.rst_n)
            inter.empty <= 1'b1;
        else
            inter.empty <= empty_next;
    end

endmodule
