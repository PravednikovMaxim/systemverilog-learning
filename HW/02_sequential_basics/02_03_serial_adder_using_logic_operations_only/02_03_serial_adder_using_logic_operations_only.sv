module serial_adder
(
  input  clk,
  input  rst,
  input  a,
  input  b,
  output sum
);

  // Note:
  // carry_d represents the combinational data input to the carry register.

  logic carry;
  wire carry_d;

  assign { carry_d, sum } = a + b + carry;

  always_ff @ (posedge clk)
    if (rst)
      carry <= '0;
    else
      carry <= carry_d;

endmodule


module serial_adder_using_logic_operations_only (
  input  logic clk,
  input  logic rst,
  input  logic a,
  input  logic b,
  output logic sum
);

logic carry;
logic carry_next;

always_ff @(posedge clk) begin
    if (rst) carry <= 1'b0;
    else carry <= carry_next;
end

assign sum = a ^ b ^ carry;
assign carry_next = (a & b) | (carry & (a ^ b));

endmodule