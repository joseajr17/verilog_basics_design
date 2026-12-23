module full_subtractor (
    input a, b, b_in,
    output d, b_out
);

wire d1, b_out1, b_out2;

half_subtractor hs1 (
    .a(a), .b(b),
    .d(d1), .b_out(b_out1)
);

half_subtractor hs2 (
    .a(d1), .b(b_in),
    .d(d), .b_out(b_out2)
);

assign b_out = b_out1 | b_out2;

endmodule