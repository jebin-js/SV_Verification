module sync_r2w(asyfifo_inter.SYNC_R2W inter);

    always_ff @(posedge inter.wr_clk or negedge inter.rst_n) begin
        if (!inter.rst_n) begin
            inter.rd_ptr_gray_sync1 <= 4'b0000;
            inter.rd_ptr_gray_sync2 <= 4'b0000;
        end
        else begin
            inter.rd_ptr_gray_sync1 <= inter.rd_ptr_gray;
            inter.rd_ptr_gray_sync2 <= inter.rd_ptr_gray_sync1;
        end
    end

endmodule
