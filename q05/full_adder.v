// Full Adder using Half Adders

module full_adder (
    input a, b, c_in,
    output s, c_out 
);

// Internal wires for connecting the submodules (partial sum and carries)
    wire s1, c1, c2;

half_adder ha1(
    .a(a), .b(b),
    .s(s1), .c_out(c1)
);

half_adder ha2 (
    .a(s1), .b(c_in),
    .s(s), .c_out(c2)
);

assign c_out = c1 | c2;

endmodule