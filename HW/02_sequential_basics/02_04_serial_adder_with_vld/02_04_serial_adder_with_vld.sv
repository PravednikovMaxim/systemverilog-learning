module serial_adder_with_vld (
  input  logic clk,
  input  logic rst,
  input  logic vld,
  input  logic a,
  input  logic b,
  input  logic last,
  output logic sum
);

logic carry;
logic carry_next;

always_ff @(posedge clk) begin
    if (rst) carry <= 1'b0;
    else if (vld) begin
        if (last) carry <= 1'b0;
        else carry <= carry_next;
    end
end

assign sum = a ^ b ^ carry;
assign carry_next = (a & b) | (carry & (a ^ b));

endmodule