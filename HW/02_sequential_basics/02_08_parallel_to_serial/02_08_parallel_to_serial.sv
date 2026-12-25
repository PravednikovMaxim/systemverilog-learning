module parallel_to_serial #(
  parameter int width = 8
) (
  input  logic              clk,
  input  logic              rst,
  input  logic              parallel_valid,
  input  logic [width-1:0]  parallel_data,
  output logic              busy,
  output logic              serial_valid,
  output logic              serial_data
);

logic [width-1:0]         data;
logic [$clog2(width)-1:0] counter;
logic                     busy_q;
logic                     load;

assign load = parallel_valid & ~busy_q;

always_ff @(posedge clk) begin
    if (rst)       data <= '0;
    else if (load) data <= parallel_data;
end

always_ff @(posedge clk) begin
    if (rst | load)
      counter <= '0;
    else if (busy_q) begin
      if (counter == width-1) counter <= '0;
      else                    counter <= counter + 1'b1;
    end
end

always_ff @(posedge clk) begin
    if (rst)
      busy_q <= 1'b0;
    else if (load)
      busy_q <= 1'b1;
    else if (busy_q && counter == width-1)
      busy_q <= 1'b0;
end

assign serial_data  = busy_q ? data[counter] : 1'b0;
assign serial_valid = busy_q;
assign busy         = busy_q;

endmodule