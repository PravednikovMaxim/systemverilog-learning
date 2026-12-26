module top #(
    parameter bit LED_ACTIVE_LOW = 1'b1,
    parameter bit BTN_ACTIVE_LOW = 1'b1
) (
    input  logic       clk,
    input  logic [3:0] btn,
    output logic [5:0] led
);

logic [3:0] sync1, sync2;
always_ff @(posedge clk) begin
    sync1 <= btn;
    sync2 <= sync1;
end

logic [3:0] pressed;
assign pressed = BTN_ACTIVE_LOW ? ~sync2 : sync2;

logic [5:0] pattern;
assign pattern = {|pressed, 1'b0, pressed};

assign led = LED_ACTIVE_LOW ? ~pattern : pattern;

endmodule