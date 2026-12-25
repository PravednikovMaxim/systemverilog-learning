//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module detect_4_bit_sequence_using_fsm
(
  input  clk,
  input  rst,
  input  a,
  output detected
);

  // Detection of the "1010" sequence

  // States (F — First, S — Second)
  enum logic[2:0]
  {
     IDLE = 3'b000,
     F1   = 3'b001,
     F0   = 3'b010,
     S1   = 3'b011,
     S0   = 3'b100
  }
  state, new_state;

  // State transition logic
  always_comb
  begin
    new_state = state;

    // This lint warning is bogus because we assign the default value above
    // verilator lint_off CASEINCOMPLETE

    case (state)
      IDLE: if (  a) new_state = F1;
      F1:   if (~ a) new_state = F0;
      F0:   if (  a) new_state = S1;
            else     new_state = IDLE;
      S1:   if (~ a) new_state = S0;
            else     new_state = F1;
      S0:   if (  a) new_state = S1;
            else     new_state = IDLE;
    endcase

    // verilator lint_on CASEINCOMPLETE

  end

  // Output logic (depends only on the current state)
  assign detected = (state == S0);

  // State update
  always_ff @ (posedge clk)
    if (rst)
      state <= IDLE;
    else
      state <= new_state;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module detect_6_bit_sequence_using_fsm (
  input  logic clk,
  input  logic rst,
  input  logic a,
  output logic detected
);

logic [2:0] state;

always_ff @(posedge clk) begin
    if (rst)
        state <= 3'd0;
    else begin
        case (state)
            3'd0: state <= a ? 3'd1 : 3'd0;
            3'd1: state <= a ? 3'd2 : 3'd0;
            3'd2: state <= a ? 3'd2 : 3'd3;
            3'd3: state <= a ? 3'd1 : 3'd4;
            3'd4: state <= a ? 3'd5 : 3'd0;
            3'd5: state <= a ? 3'd6 : 3'd0;
            3'd6: state <= a ? 3'd2 : 3'd3;
        endcase
    end
end

assign detected = (state == 3'd6);

endmodule