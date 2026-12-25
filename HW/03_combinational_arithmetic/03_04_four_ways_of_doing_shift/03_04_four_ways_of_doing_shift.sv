module left_shift_of_8_by_3_using_left_shift_operation (input  [7:0] a, output [7:0] res);

  assign res = a << 3;

endmodule

// We are ignoring bits a[7:5] on purpose
// verilator lint_off UNUSEDSIGNAL

module left_shift_of_8_by_3_using_concatenation (input  [7:0] a, output [7:0] res);

  assign res = { a [4:0], 3'b0 };

endmodule

// verilator lint_on UNUSEDSIGNAL

module left_shift_of_8_by_3_using_for_inside_always (input  [7:0] a, output logic [7:0] res);

  always_comb
    for (int i = 0; i < 8; i ++)
      res [i] = i < 3 ? 1'b0 : a [i - 3];

endmodule

// We are ignoring bits a[7:5] on purpose
// verilator lint_off UNUSEDSIGNAL

module left_shift_of_8_by_3_using_for_inside_generate (input  [7:0] a, output [7:0] res);

  genvar i;

  generate
    for (i = 0; i < 8; i ++)
      if (i < 3) begin : zero_bit_gen
        assign res [i] = 1'b0;
      end
      else begin : shifted_bit_gen
        assign res [i] = a [i - 3];
      end
  endgenerate

endmodule


module right_shift_of_N_by_S_using_right_shift_operation #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

assign res = a >> S;

endmodule


module right_shift_of_N_by_S_using_concatenation #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

generate
    if (S == 0) begin : g_no_shift
        assign res = a;
    end else if (S >= N) begin : g_all_zero
        assign res = '0;
    end else begin : g_shift
        assign res = {{S{1'b0}}, a[N - 1:S]};
    end
endgenerate

endmodule


module right_shift_of_N_by_S_using_for_inside_always #(
  parameter N = 8,
  parameter S = 3
) (
  input  logic [N - 1:0] a,
  output logic [N - 1:0] res
);

always_comb begin
    for (int i = 0; i < N; i++) begin
        if (i + S < N) res[i] = a[i + S];
        else           res[i] = 1'b0;
    end
end

endmodule


module right_shift_of_N_by_S_using_for_inside_generate #(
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
        end else begin : g_zero
            assign res[i] = 1'b0;
        end
    end
endgenerate

endmodule
