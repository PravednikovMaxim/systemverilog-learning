module fibonacci
(
  input               clk,
  input               rst,
  output logic [15:0] num
);

  logic [15:0] num2;

  always_ff @ (posedge clk)
    if (rst)
      { num, num2 } <= { 16'd1, 16'd1 };
    else
      { num, num2 } <= { num2, num + num2 };

endmodule



module fibonacci_2 (
  input  logic       clk,
  input  logic       rst,
  output logic [15:0] num,
  output logic [15:0] num2
);

logic [15:0] n;
logic [15:0] n2;

always_ff @(posedge clk) begin
    if (rst) begin
        n <= 16'b0000_0000_0000_0001;
        n2 <= 16'b0000_0000_0000_0001;
    end
    else begin
        n <= n + n2;
        n2 <= n + n2 + n2;
    end
end

assign num = n;
assign num2 = n2;

endmodule