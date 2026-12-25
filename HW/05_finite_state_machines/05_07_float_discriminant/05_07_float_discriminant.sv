module float_discriminant #(
    parameter FLEN = 64
) (
    input                     clk,
    input                     rst,

    input                     arg_vld,
    input        [FLEN - 1:0] a,
    input        [FLEN - 1:0] b,
    input        [FLEN - 1:0] c,

    output logic              res_vld,
    output logic [FLEN - 1:0] res,
    output logic              res_negative,
    output logic              err,

    output logic              busy
);

localparam logic [63:0] FOUR = 64'h4010_0000_0000_0000;

typedef enum logic [3:0] {
    ST_IDLE,
    ST_BB,      W_BB,
    ST_AC,      W_AC,
    ST_4AC,     W_4AC,
    ST_SUB,     W_SUB,
    ST_DONE
} state_t;

state_t state;

logic [FLEN - 1:0] a_q, b_q, c_q;
logic [FLEN - 1:0] bb_q, ac_q, fourac_q;
logic              err_q;

logic [FLEN - 1:0] mul_a, mul_b, mul_res;
logic              mul_up, mul_down, mul_busy, mul_err;

logic [FLEN - 1:0] sub_a, sub_b, sub_res;
logic              sub_up, sub_down, sub_busy, sub_err;

f_mult mult (
    .clk        (clk),
    .rst        (rst),
    .a          (mul_a),
    .b          (mul_b),
    .up_valid   (mul_up),
    .res        (mul_res),
    .down_valid (mul_down),
    .busy       (mul_busy),
    .error      (mul_err)
);

f_sub sub (
    .clk        (clk),
    .rst        (rst),
    .a          (sub_a),
    .b          (sub_b),
    .up_valid   (sub_up),
    .res        (sub_res),
    .down_valid (sub_down),
    .busy       (sub_busy),
    .error      (sub_err)
);

always_comb begin
    mul_a  = '0;
    mul_b  = '0;
    mul_up = 1'b0;
    sub_a  = bb_q;
    sub_b  = fourac_q;
    sub_up = 1'b0;

    case (state)
        ST_BB:  begin mul_up = 1'b1; mul_a = b_q;  mul_b = b_q;  end
        ST_AC:  begin mul_up = 1'b1; mul_a = a_q;  mul_b = c_q;  end
        ST_4AC: begin mul_up = 1'b1; mul_a = ac_q; mul_b = FOUR; end
        ST_SUB: begin sub_up = 1'b1; end
        default: ;
    endcase
end

always_ff @(posedge clk) begin
    if (rst) begin
        state <= ST_IDLE;
        err_q <= 1'b0;
    end else begin
        case (state)
            ST_IDLE: begin
                if (arg_vld) begin
                    a_q   <= a;
                    b_q   <= b;
                    c_q   <= c;
                    err_q <= 1'b0;
                    state <= ST_BB;
                end
            end

            ST_BB:  state <= W_BB;
            W_BB: if (mul_down) begin
                bb_q  <= mul_res;
                err_q <= err_q | mul_err;
                state <= ST_AC;
            end

            ST_AC:  state <= W_AC;
            W_AC: if (mul_down) begin
                ac_q  <= mul_res;
                err_q <= err_q | mul_err;
                state <= ST_4AC;
            end

            ST_4AC: state <= W_4AC;
            W_4AC: if (mul_down) begin
                fourac_q <= mul_res;
                err_q    <= err_q | mul_err;
                state    <= ST_SUB;
            end

            ST_SUB: state <= W_SUB;
            W_SUB: if (sub_down) begin
                res   <= sub_res;
                err_q <= err_q | sub_err;
                state <= ST_DONE;
            end

            ST_DONE: state <= ST_IDLE;

            default: state <= ST_IDLE;
        endcase
    end
end

assign res_vld      = (state == ST_DONE);
assign res_negative = res[FLEN - 1];
assign err          = err_q;
assign busy         = (state != ST_IDLE);

endmodule