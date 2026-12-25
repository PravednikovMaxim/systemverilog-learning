module halve_tokens (
  input  logic clk,
  input  logic rst,
  input  logic a,
  output logic b
);

logic odd_q;

always_ff @(posedge clk) begin
    if (rst)    odd_q <= 1'b0;
    else if (a) odd_q <= ~odd_q;
end

assign b = a & odd_q;

endmodule