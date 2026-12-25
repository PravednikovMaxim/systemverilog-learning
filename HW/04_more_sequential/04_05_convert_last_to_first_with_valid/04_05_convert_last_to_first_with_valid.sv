module conv_last_to_first #(
  parameter width = 8
) (
  input  logic               clock,
  input  logic               reset,

  input  logic               up_valid,
  input  logic               up_last,
  input  logic [width - 1:0] up_data,

  output logic               down_valid,
  output logic               down_first,
  output logic [width - 1:0] down_data
);

logic down_first_q;

always_ff @(posedge clock) begin
    if (reset)
        down_first_q <= 1'b1;
    else if (up_valid)
        down_first_q <= up_last;
end

assign down_valid = up_valid;
assign down_data  = up_data;
assign down_first = down_first_q;

endmodule