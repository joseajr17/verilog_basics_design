`timescale 1ns/1ps
module tb ();
    // Signs Declaration
    reg a, b;
    wire s, c_out;

    // DUT
    half_adder dut (
        .a(a), .b(b), .s(s), .c_out(c_out)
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