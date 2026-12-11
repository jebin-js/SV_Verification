module write_pointer(asyfifo_inter.WR_PTR inter);

   

always_ff @(posedge inter.wr_clk or negedge inter.rst_n) begin
        if (!inter.rst_n)
            inter.wr_ptr_bin <= 4'b0000;
        else if (inter.wr_en && !inter.full)
            inter.wr_ptr_bin <= inter.wr_ptr_bin + 1'b1;
    end

    always_comb begin
        inter.wr_ptr_gray =
            inter.wr_ptr_bin ^ (inter.wr_ptr_bin >> 1);
    end

endmodule
