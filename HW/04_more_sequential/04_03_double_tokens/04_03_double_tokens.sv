module double_tokens (
  input        clk,
  input        rst,
  input        a,
  output logic b,
  output logic overflow
);

logic [8:0] cnt;
logic [8:0] cnt_next;

assign b = a | (cnt != 9'd0);

assign cnt_next = cnt + (a ? 9'd2 : 9'd0) - (b ? 9'd1 : 9'd0);

always_ff @(posedge clk) begin
    if (rst) begin
        cnt      <= '0;
        overflow <= 1'b0;
    end else begin
        if (!overflow)
            cnt <= cnt_next; 
        if (cnt_next > 9'd200)
            overflow <= 1'b1;
    end
end

endmodule
