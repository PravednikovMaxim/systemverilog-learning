module signed_add_with_saturation
(
  input  logic [3:0] a,
  input  logic [3:0] b,
  output logic [3:0] sum
);

logic [3:0] raw_sum;
logic       overflow;

assign raw_sum  = a + b;
assign overflow = (a[3] ~^ b[3]) & (a[3] ^ raw_sum[3]);

always_comb begin
    if (overflow)
        sum = a[3] ? 4'b1000 : 4'b0111;
    else
      sum = raw_sum;
end

endmodule