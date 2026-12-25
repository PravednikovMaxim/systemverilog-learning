module signed_mul_4
(
  input  signed [3:0] a, b,
  output signed [7:0] res
);

  assign res = a * b;

endmodule

// A parameterized module
// that implements the unsigned multiplication of N-bit numbers
// which produces 2N-bit result

module unsigned_mul
# (
  parameter n = 8
)
(
  input  [    n - 1:0] a, b,
  output [2 * n - 1:0] res
);

  assign res = a * b;

endmodule



module signed_or_unsigned_mul #(
  parameter int n = 8
) (
  input  logic [n - 1:0]     a,
  input  logic [n - 1:0]     b,
  input  logic               signed_mul,
  output logic [2 * n - 1:0] res
);

logic signed [n:0]         a_ext, b_ext;
logic signed [2 * n + 1:0] prod;

assign a_ext = {signed_mul & a[n-1], a};
assign b_ext = {signed_mul & b[n-1], b};

assign prod = a_ext * b_ext;

assign res = prod[2 * n - 1:0];

endmodule