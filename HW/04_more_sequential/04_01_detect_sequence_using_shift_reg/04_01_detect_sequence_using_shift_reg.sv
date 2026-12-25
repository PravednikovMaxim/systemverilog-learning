module detect_4_bit_sequence_using_shift_reg
(
  input  clk,
  input  rst,
  input  new_bit,
  output detected
);

  // Detection of the "1010" sequence using shift register

  logic [3:0] shift_reg;

  assign detected =   shift_reg[3] &
                    ~ shift_reg[2] &
                      shift_reg[1] &
                    ~ shift_reg[0];

  always_ff @ (posedge clk)
    if (rst)
      shift_reg <= '0;
    else
      shift_reg <= {shift_reg[2:0], new_bit };

endmodule


module detect_6_bit_sequence_using_shift_reg (
  input  logic clk,
  input  logic rst,
  input  logic new_bit,
  output logic detected
);

logic [5:0] shift_reg;

always_ff @(posedge clk) begin
    if (rst)
        shift_reg <= 6'b000000;
    else
        shift_reg <= {shift_reg[4:0], new_bit};
end

assign detected = (shift_reg == 6'b110011);

endmodule
