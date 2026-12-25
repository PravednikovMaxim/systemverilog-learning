module formula_2_fsm
(
    input               clk,
    input               rst,

    input               arg_vld,
    input        [31:0] a,
    input        [31:0] b,
    input        [31:0] c,

    output logic        res_vld,
    output logic [31:0] res,

    // isqrt interface
    output logic        isqrt_x_vld,
    output logic [31:0] isqrt_x,

    input               isqrt_y_vld,
    input        [15:0] isqrt_y
);

typedef enum logic [2:0] {
    ST_IDLE,
    ST_WAIT_C1,
    ST_WAIT_C2,
    ST_SEND_B,
    ST_WAIT_B,
    ST_SEND_A,
    ST_WAIT_A,
    ST_DONE
} state_t;

state_t      state;
logic [31:0] a_q;
logic [31:0] b_q;
logic [31:0] sum;

always_ff @(posedge clk) begin
    if (rst) begin
        state <= ST_IDLE;
    end else begin
        case (state)
            ST_IDLE: begin
                if (arg_vld) begin
                    sum   <= c;
                    a_q   <= a;
                    b_q   <= b;
                    state <= ST_WAIT_C1;
                end
            end

            ST_WAIT_C1: begin
                if (isqrt_y_vld) begin
                    state <= ST_WAIT_C2;
                end
            end

            ST_WAIT_C2: begin
                sum <= isqrt_y + b_q;
                state <= ST_SEND_B;
            end

            ST_SEND_B: begin
                state <= ST_WAIT_B;
            end

            ST_WAIT_B: begin
                if (isqrt_y_vld) begin
                    sum   <= isqrt_y + a_q;
                    state <= ST_SEND_A;
                end
            end

            ST_SEND_A: begin
                state <= ST_WAIT_A;
            end

            ST_WAIT_A: begin
                if (isqrt_y_vld) begin
                    sum   <= isqrt_y;
                    state <= ST_DONE;
                end
            end

            ST_DONE: state <= ST_IDLE;

            default: state <= ST_IDLE;
        endcase
    end
end

assign isqrt_x_vld = (state == ST_IDLE & arg_vld) | (state == ST_SEND_B) | (state == ST_SEND_A);
assign isqrt_x     = sum;

assign res         = sum;
assign res_vld     = (state == ST_DONE);

endmodule
