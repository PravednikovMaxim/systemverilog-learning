module posedge_detector (input clk, rst, a, output detected);

  logic a_r;

  // Note:
  // The a_r flip-flop input value d propogates to the output q
  // only on the next clock cycle.

  always_ff @ (posedge clk)
    if (rst)
      a_r <= '0;
    else
      a_r <= a;

  assign detected = ~ a_r & a;

endmodule


module one_cycle_pulse_detector (
  input  logic clk,
  input  logic rst,
  input  logic a,
  output logic detected
);

logic d1, d2;

always_ff @(posedge clk) d1 <= ~rst & a;

always_ff @(posedge clk) d2 <= ~rst & d1;     

assign detected = ~d2 & d1 & ~a;

endmodule