`timescale 1ns/1ps

module tb ();
    // Signs Declaration
    reg a, b;
    wire out_and, out_or, out_not, out_nand, out_nor, out_xor, out_xnor;

    // DUT
    data_model_gates dut(
        .a(a), .b(b),
        .out_and(out_and), .out_or(out_or), .out_not(out_not), .out_nand(out_nand), 
        .out_nor(out_nor), .out_xor(out_xor), .out_xnor(out_xnor)
    );

    // Stimuli
    initial begin
        $display("Start tests...");
        $dumpfile("dump.vcd");
        $dumpvars(0);

        a = 0; b = 0; 
        #5
        a = 0; b = 1; 
        #5
        a = 1; b = 0; 
        #5
        a = 1; b = 1; 
        #5
        $finish;
    end
endmodule