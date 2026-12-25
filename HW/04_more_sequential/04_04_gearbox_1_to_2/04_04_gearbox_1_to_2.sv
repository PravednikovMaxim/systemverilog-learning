module gearbox_1_to_2 #(
  parameter width = 8
) (
  input                    clk,
  input                    rst,

  input                    up_vld,
  input  [    width - 1:0] up_data,

  output                   down_vld,
  output [2 * width - 1:0] down_data
);

logic [width - 1:0] data_q;
logic               have_first;

always_ff @(posedge clk) begin
    if (rst)
        have_first <= 1'b0;
    else if (up_vld)
        have_first <= ~have_first;
end

always_ff @(posedge clk) begin
    if (up_vld & ~have_first)
        data_q <= up_data;
end

assign down_vld  = up_vld & have_first;
assign down_data = {data_q, up_data};

endmodule