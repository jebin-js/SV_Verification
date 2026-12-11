module read_pointer(asyfifo_inter.RD_PTR inter);

    always_ff @(posedge inter.rd_clk or negedge inter.rst_n) begin
        if (!inter.rst_n)
            inter.rd_ptr_bin <= 4'b0000;
        else if (inter.rd_en && !inter.empty)
            inter.rd_ptr_bin <= inter.rd_ptr_bin + 1'b1;
    end

   
    always_comb begin
      inter.rd_ptr_gray =  inter.rd_ptr_bin ^ (inter.rd_ptr_bin >> 1);
                                                 end
                                           

endmodule
