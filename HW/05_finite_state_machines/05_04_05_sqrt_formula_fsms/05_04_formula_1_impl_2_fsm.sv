module formula_1_impl_2_fsm
(
    input               clk,
    input               rst,

    input               arg_vld,
    input        [31:0] a,
    input        [31:0] b,
    input        [31:0] c,

    output logic        res_vld,
    output logic [31:0] res,

    output logic        isqrt_1_x_vld,
    output logic [31:0] isqrt_1_x,
    input               isqrt_1_y_vld,
    input        [15:0] isqrt_1_y,

    output logic        isqrt_2_x_vld,
    output logic [31:0] isqrt_2_x,
    input               isqrt_2_y_vld,
    input        [15:0] isqrt_2_y
);

typedef enum logic [2:0] {
    ST_IDLE,
    ST_WAIT_AB,
    ST_SEND_C,
    ST_WAIT_C,
    ST_DONE
} state_t;

state_t      state;
logic [31:0] c_q;
logic [31:0] sum;

always_ff @(posedge clk) begin
    if (rst) begin
        state <= ST_IDLE;
    end else begin
        case (state)
            ST_IDLE: begin
                if (arg_vld) begin
                    c_q   <= c;
                    state <= ST_WAIT_AB;
                end
            end

            ST_WAIT_AB: begin
                if (isqrt_1_y_vld & isqrt_2_y_vld) begin sum <= isqrt_1_y + isqrt_2_y; state <= ST_SEND_C; end
            end

            ST_SEND_C: begin
                state <= ST_WAIT_C;
            end

            ST_WAIT_C: begin
                if (isqrt_1_y_vld) begin
                    sum   <= sum + isqrt_1_y;
                    state <= ST_DONE;
                end
            end

            ST_DONE: state <= ST_IDLE;

            default: state <= ST_IDLE;
        endcase
    end
end

assign isqrt_1_x_vld = (state == ST_IDLE & arg_vld) | (state == ST_SEND_C);
assign isqrt_1_x     = (state == ST_SEND_C) ? c_q : a;

assign isqrt_2_x_vld = (state == ST_IDLE) & arg_vld;
assign isqrt_2_x     = b;

assign res           = sum;
assign res_vld       = (state == ST_DONE);

endmodule