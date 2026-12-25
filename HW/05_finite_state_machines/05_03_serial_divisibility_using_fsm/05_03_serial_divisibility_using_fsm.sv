//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module serial_divisibility_by_3_using_fsm
(
  input  clk,
  input  rst,
  input  new_bit,
  output div_by_3
);

  // States
  enum logic[1:0]
  {
     mod_0 = 2'b00,
     mod_1 = 2'b01,
     mod_2 = 2'b10
  }
  state, new_state;

  // State transition logic
  always_comb
  begin
    new_state = state;

    // This lint warning is bogus because we assign the default value above
    // verilator lint_off CASEINCOMPLETE

    case (state)
      mod_0 : if(new_bit) new_state = mod_1;
              else        new_state = mod_0;
      mod_1 : if(new_bit) new_state = mod_0;
              else        new_state = mod_2;
      mod_2 : if(new_bit) new_state = mod_2;
              else        new_state = mod_1;
    endcase

    // verilator lint_on CASEINCOMPLETE

  end

  // Output logic
  assign div_by_3 = state == mod_0;

  // State update
  always_ff @ (posedge clk)
    if (rst)
      state <= mod_0;
    else
      state <= new_state;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module serial_divisibility_by_5_using_fsm (
  input  logic clk,
  input  logic rst,
  input  logic new_bit,
  output logic div_by_5
);

logic [2:0] mod;

always_ff @(posedge clk) begin
    if (rst) begin
        mod <= 3'd0;
    end
    else begin
        case (mod)
            3'd0: mod <= 3'd0 + new_bit;
            3'd1: mod <= 3'd2 + new_bit;
            3'd2: mod <= 3'd4 + new_bit;
            3'd3: mod <= 3'd1 + new_bit;
            3'd4: mod <= 3'd3 + new_bit;
            3'd5: mod <= 3'd0 + new_bit;
        endcase
    end
end

assign div_by_5 = (mod == 3'd0) | (mod == 3'd5);

endmodule
