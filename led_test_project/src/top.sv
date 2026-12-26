module top #(
    parameter bit ACTIVE_LOW = 1'b1
) (
    input  logic       clk,
    output logic [5:0] led
);

localparam int CLK_HZ   = 27_000_000;
localparam int STEP_CNT = CLK_HZ / 5;

logic [$clog2(STEP_CNT)-1:0] cnt   = '0;
logic [2:0]                  pos   = '0;
logic [5:0]                  pattern;

always_ff @(posedge clk) begin
    if (cnt == STEP_CNT - 1) begin
        cnt <= '0;
        pos <= (pos == 3'd5) ? 3'd0 : pos + 3'd1;
    end else begin
        cnt <= cnt + 1'b1;
    end
end

always_comb begin
    pattern      = '0;
    pattern[pos] = 1'b1;
end

assign led = ACTIVE_LOW ? ~pattern : pattern;

endmodule