module serial_to_parallel #(
  parameter width = 8
) (
input  logic              clk,
input  logic              rst,
input  logic              serial_valid,
input  logic              serial_data,
output logic              parallel_valid,
output logic [width-1:0]  parallel_data
);

logic [width-1:0]         data;
logic [$clog2(width)-1:0] counter;
logic                     done;

logic last_bit;
assign last_bit = serial_valid & (counter == width-1);

always_ff @(posedge clk) begin
    if (rst) counter <= '0;
    else if (serial_valid) begin
        if (counter == width-1) counter <= '0;
        else                    counter <= counter + 1'b1;
    end
end

always_ff @(posedge clk) begin
if (rst)
    data <= '0;
else if (serial_valid)
    data[counter] <= serial_data;
end

always_ff @(posedge clk) begin
    if (rst) done <= 1'b0;
    else     done <= last_bit;
end

assign parallel_data  = data;
assign parallel_valid = done;

endmodule