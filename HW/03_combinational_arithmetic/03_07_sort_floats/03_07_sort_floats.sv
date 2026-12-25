module sort_two_floats_ab (
    input        [FLEN - 1:0] a,
    input        [FLEN - 1:0] b,

    output logic [FLEN - 1:0] res0,
    output logic [FLEN - 1:0] res1,
    output                    err
);

    logic a_less_or_equal_b;

    f_less_or_equal i_floe (
        .a   ( a                 ),
        .b   ( b                 ),
        .res ( a_less_or_equal_b ),
        .err ( err               )
    );

    always_comb begin : a_b_compare
        if ( a_less_or_equal_b ) begin
            res0 = a;
            res1 = b;
        end
        else
        begin
            res0 = b;
            res1 = a;
        end
    end

endmodule

//----------------------------------------------------------------------------
// Example - different style
//----------------------------------------------------------------------------

module sort_two_floats_array
(
    input        [0:1][FLEN - 1:0] unsorted,
    output logic [0:1][FLEN - 1:0] sorted,
    output                         err
);

    logic u0_less_or_equal_u1;

    f_less_or_equal i_floe
    (
        .a   ( unsorted [0]        ),
        .b   ( unsorted [1]        ),
        .res ( u0_less_or_equal_u1 ),
        .err ( err                 )
    );

    always_comb
        if (u0_less_or_equal_u1)
            sorted = unsorted;
        else
              {   sorted [0],   sorted [1] }
            = { unsorted [1], unsorted [0] };

endmodule


module sort_three_floats #(
  parameter FLEN = 64
) (
  input        [0:2][FLEN - 1:0] unsorted,
  output logic [0:2][FLEN - 1:0] sorted,
  output                         err
);

logic le01, le02, le12;
logic err01, err02, err12;

f_less_or_equal cmp01 (.a(unsorted[0]), .b(unsorted[1]), .res(le01), .err(err01));
f_less_or_equal cmp02 (.a(unsorted[0]), .b(unsorted[2]), .res(le02), .err(err02));
f_less_or_equal cmp12 (.a(unsorted[1]), .b(unsorted[2]), .res(le12), .err(err12));

assign err = err01 | err02 | err12;

always_comb begin
    if (le01) begin
        if (le12)      sorted = {unsorted[0], unsorted[1], unsorted[2]};
        else if (le02) sorted = {unsorted[0], unsorted[2], unsorted[1]};
        else           sorted = {unsorted[2], unsorted[0], unsorted[1]};
    end else begin
        if (le02)      sorted = {unsorted[1], unsorted[0], unsorted[2]};
        else if (le12) sorted = {unsorted[1], unsorted[2], unsorted[0]};
        else           sorted = {unsorted[2], unsorted[1], unsorted[0]};
    end
end

endmodule