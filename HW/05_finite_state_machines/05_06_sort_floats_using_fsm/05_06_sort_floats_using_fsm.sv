module sort_floats_using_fsm #(
    parameter FLEN = 64
) (
    input                          clk,
    input                          rst,

    input                          valid_in,
    input        [0:2][FLEN - 1:0] unsorted,

    output logic                   valid_out,
    output logic [0:2][FLEN - 1:0] sorted,
    output logic                   err,
    output logic                   busy,

    // f_less_or_equal interface
    output logic      [FLEN - 1:0] f_le_a,
    output logic      [FLEN - 1:0] f_le_b,
    input                          f_le_res,
    input                          f_le_err
);

typedef enum logic [1:0] {
    ST_IDLE,
    ST_S1,
    ST_S2,
    ST_DONE
} state_t;

state_t state;

logic [0:2][FLEN - 1:0] data;
logic                   le01, le02;
logic                   err_q;

always_comb begin
    case (state)
        ST_IDLE: begin f_le_a = unsorted[0]; f_le_b = unsorted[1]; end
        ST_S1:   begin f_le_a = data[0];     f_le_b = data[2];     end
        default: begin f_le_a = data[1];     f_le_b = data[2];     end
    endcase
end

always_ff @(posedge clk) begin
    if (rst) begin
            state <= ST_IDLE;
            err_q <= 1'b0;
    end
    else begin
        case (state)
            ST_IDLE: begin
                if (valid_in) begin
                    data  <= unsorted;
                    le01  <= f_le_res;
                    err_q <= f_le_err;
                    state <= ST_S1;
                end
            end

            ST_S1: begin
                le02  <= f_le_res;
                err_q <= err_q | f_le_err;
                state <= ST_S2;
            end

            ST_S2: begin
                err_q <= err_q | f_le_err;
                if (le01) begin
                    if (f_le_res)  sorted <= {data[0], data[1], data[2]};
                    else if (le02) sorted <= {data[0], data[2], data[1]};
                    else           sorted <= {data[2], data[0], data[1]};
                end
                else begin
                    if (le02)          sorted <= {data[1], data[0], data[2]};
                    else if (f_le_res) sorted <= {data[1], data[2], data[0]};
                    else               sorted <= {data[2], data[1], data[0]};
                end
                state <= ST_DONE;
            end

            ST_DONE: state <= ST_IDLE;
        endcase
    end
end

assign valid_out = (state == ST_DONE);
assign err       = err_q;
assign busy      = (state == ST_S1) | (state == ST_S2);

endmodule