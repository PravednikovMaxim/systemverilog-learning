module mux
(
  input  d0, d1,
  input  sel,
  output y
);

  assign y = sel ? d1 : d0;

endmodule


module or_gate_using_mux
(
  input  a, b,
  output o
);

mux m(
    .d0(a),
    .d1(1'b1),
    .sel(b),
    .y(o)
    );

endmodule