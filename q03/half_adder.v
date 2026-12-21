module half_adder (
    input a, b,
    output s, c_out
);

assign s = a ^ b;
assign c_out = a & b;

endmodule