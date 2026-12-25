module round_robin_arbiter_with_2_requests (
  input        clk,
  input        rst,
  input  logic [1:0] requests,
  output logic [1:0] grants
);

logic priority_q;

always_comb begin
    case (requests)
    2'b01:   grants = 2'b01;
    2'b10:   grants = 2'b10;
    2'b11:   grants = priority_q ? 2'b10 : 2'b01;
    default: grants = 2'b00;
    endcase
end

always_ff @(posedge clk) begin
    if (rst)
        priority_q <= 1'b0;
    else if (grants[0])
        priority_q <= 1'b1;
    else if (grants[1])
        priority_q <= 1'b0;
end

endmodule