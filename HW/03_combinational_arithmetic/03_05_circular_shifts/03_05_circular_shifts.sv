module circular_left_shift_of_N_by_S_using_bit_slices_and_concatenation
# (parameter N = 8, S = 3)
(input  [N - 1:0] a, output [N - 1:0] res);

  assign res = { a [N - S - 1:0], a [N - 1 : N - S] };

endmodule

module circular_left_shift_of_N_by_S_by_ORing_the_results_of_shift_operations
# (parameter N = 8, S = 3)
(input  [N - 1:0] a, output [N - 1:0] res);

  assign res = (a << S) | (a >> (N - S));

endmodule


module circular_right_shift_of_N_by_S_using_bit_slices_and_concatenation #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

localparam int SH = S % N;

generate
    if (SH == 0) begin : g_no_shift
        assign res = a;
    end else begin : g_shift
        assign res = {a[SH - 1:0], a[N - 1:SH]};
    end
endgenerate

endmodule


module circular_right_shift_of_N_by_S_by_ORing_the_results_of_shift_operations #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

localparam int SH = S % N;

assign res = (a >> SH) | (a << (N - SH));

endmodule
