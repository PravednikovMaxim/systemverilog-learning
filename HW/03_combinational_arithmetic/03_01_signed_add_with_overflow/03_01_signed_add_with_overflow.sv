module signed_add_with_overflow (
  input  logic [3:0] a,
  input  logic [3:0] b,
  output logic [3:0] sum,
  output logic       overflow
);

assign sum = a + b;

assign overflow = (~a[3] & ~b[3] &  sum[3])
                | ( a[3] &  b[3] & ~sum[3]);

endmodule