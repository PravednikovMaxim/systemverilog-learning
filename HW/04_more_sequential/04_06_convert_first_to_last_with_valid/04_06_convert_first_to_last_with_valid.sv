module conv_first_to_last_no_ready #(
  parameter width = 8
) (
  input  logic               clock,
  input  logic               reset,

  input  logic               up_valid,
  input  logic               up_first,
  input  logic [width - 1:0] up_data,

  output logic               down_valid,
  output logic               down_last,
  output logic [width - 1:0] down_data
);

logic [width - 1:0] data_q;
logic               valid_q;

always_ff @(posedge clock) begin
    if (reset)
        valid_q <= 1'b0;
    else if (up_valid)
        valid_q <= 1'b1;
end

always_ff @(posedge clock) begin
    if (up_valid)
        data_q <= up_data;
end

assign down_valid = up_valid & valid_q;
assign down_data  = data_q;
assign down_last  = up_first;

endmodule