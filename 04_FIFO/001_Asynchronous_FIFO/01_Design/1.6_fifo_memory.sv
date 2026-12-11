module fifo_memory(asyfifo_inter.FIFO_MEM inter);

    logic [7:0] mem [0:7];

    // Write operation
    always_ff @(posedge inter.wr_clk) begin
        if (inter.rst_n && inter.wr_en && !inter.full)
            mem[inter.wr_ptr_bin[2:0]] <= inter.data_in;
    end

    // Read operation
    always_ff @(posedge inter.rd_clk or negedge inter.rst_n) begin
        if (!inter.rst_n)
            inter.data_out <= 8'b0;
        else if (inter.rd_en && !inter.empty)
            inter.data_out <= mem[inter.rd_ptr_bin[2:0]];
    end

endmodule
