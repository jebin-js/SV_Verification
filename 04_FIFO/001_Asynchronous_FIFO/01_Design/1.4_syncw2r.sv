module sync_w2r(asyfifo_inter.SYNC_W2R inter);

    always_ff @(posedge inter.rd_clk or negedge inter.rst_n) begin
        if (!inter.rst_n) begin
            inter.wr_ptr_gray_sync1 <= 4'b0000;
            inter.wr_ptr_gray_sync2 <= 4'b0000;
        end
        else begin
            inter.wr_ptr_gray_sync1 <= inter.wr_ptr_gray;
            inter.wr_ptr_gray_sync2 <= inter.wr_ptr_gray_sync1;
        end
    end

endmodule
