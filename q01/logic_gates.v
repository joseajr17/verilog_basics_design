// AND, OR, NOT, NAND, NOR, XOR, XNOR
module logic_gates (
    input a, b, 
    output out_and, out_or, out_not, out_nand, out_nor, out_xor, out_xnor
);
    and and1  (out_and, a, b);
    or or1   (out_or, a, b);
    not not1  (out_not, b);
    nand nand1 (out_nand, a, b);
    nor nor1  (out_nor, a, b);
    xor xor1  (out_xor, a, b);
    xnor xnor1 (out_xnor, a, b);

endmodule