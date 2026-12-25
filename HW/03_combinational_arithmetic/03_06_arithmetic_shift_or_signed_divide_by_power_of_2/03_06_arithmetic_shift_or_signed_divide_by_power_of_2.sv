module arithmetic_right_shift_of_N_by_S_using_arithmetic_right_shift_operation
# (parameter N = 8, S = 3)
(input  [N - 1:0] a, output [N - 1:0] res);

  wire signed [N - 1:0] as = a;
  assign res = as >>> S;

endmodule


module arithmetic_right_shift_of_N_by_S_using_concatenation #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

generate
    if (S == 0) begin : g_no_shift
        assign res = a;
    end else if (S >= N) begin : g_all_sign
        assign res = {N{a[N - 1]}};
    end else begin : g_shift
        assign res = {{S{a[N - 1]}}, a[N - 1:S]};
    end
endgenerate

endmodule


module arithmetic_right_shift_of_N_by_S_using_for_inside_always #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

always_comb begin
    for (int i = 0; i < N; i++) begin
        if (i + S < N) res[i] = a[i + S];
        else           res[i] = a[N - 1];
    end
end

endmodule


module arithmetic_right_shift_of_N_by_S_using_for_inside_generate #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

genvar i;
generate
    for (i = 0; i < N; i++) begin : g_bit
        if (i + S < N) begin : g_src
            assign res[i] = a[i + S];
        end else begin : g_sign
            assign res[i] = a[N - 1];
        end
    end
endgenerate

endmodule