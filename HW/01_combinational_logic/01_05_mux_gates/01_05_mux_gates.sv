module mux_4_1
(
    input  [3:0] d0, d1, d2, d3,
    input  [1:0] sel,
    output [3:0] y
);

    assign y = (d0 & {4{~sel[1] & ~sel[0]}})
             | (d1 & {4{~sel[1] &  sel[0]}})
             | (d2 & {4{ sel[1] & ~sel[0]}})
             | (d3 & {4{ sel[1] &  sel[0]}});

endmodule