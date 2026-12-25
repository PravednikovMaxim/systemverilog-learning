module mux
(
  input  d0, d1,
  input  sel,
  output y
);

  assign y = sel ? d1 : d0;

endmodule


module xor_gate_using_mux
(
  input  a, b,
  output o
);

wire c;

mux d(
    .d0(1'b1),
    .d1(1'b0),
    .sel(b),
    .y(c)
    );

mux e(
    .d0(b),
    .d1(c),
    .sel(a),
    .y(o)
    );

endmodule
