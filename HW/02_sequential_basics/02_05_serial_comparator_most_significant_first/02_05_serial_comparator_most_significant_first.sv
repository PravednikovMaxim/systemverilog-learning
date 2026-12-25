module serial_comparator_least_significant_first
(
  input  clk,
  input  rst,
  input  a,
  input  b,
  output a_less_b,
  output a_eq_b,
  output a_greater_b
);

  logic prev_a_eq_b, prev_a_less_b;

  assign a_eq_b      = prev_a_eq_b & (a == b);
  assign a_less_b    = (~ a & b) | (a == b & prev_a_less_b);
  assign a_greater_b = (~ a_eq_b) & (~ a_less_b);

  always_ff @ (posedge clk)
    if (rst)
    begin
      prev_a_eq_b   <= '1;
      prev_a_less_b <= '0;
    end
    else
    begin
      prev_a_eq_b   <= a_eq_b;
      prev_a_less_b <= a_less_b;
    end

endmodule


module serial_comparator_most_significant_first (
  input  logic clk,
  input  logic rst,
  input  logic a,
  input  logic b,
  output logic a_less_b,
  output logic a_eq_b,
  output logic a_greater_b
);

logic [2:0] a_b;

always_ff @(posedge clk) begin
    if (rst)
        a_b <= 3'b010;
    else if (a_b[1]) begin
        if      (a == b) a_b <= 3'b010;
        else if (a >  b) a_b <= 3'b100;
        else             a_b <= 3'b001;
    end
end

assign a_greater_b = a_b[2] | (a_b[1] &  a & ~b);
assign a_less_b    = a_b[0] | (a_b[1] & ~a &  b);
assign a_eq_b      = a_b[1] & ~(a ^ b);

endmodule