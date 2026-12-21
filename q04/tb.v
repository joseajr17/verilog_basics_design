`timescale 1ns/1ps
module tb ();
    // Signs Declaration
    reg a, b, c_in;
    wire s, c_out;

    // DUT
    full_adder dut (
        .a(a), .b(b), .c_in(c_in),
        .s(s), .c_out(c_out)
    );
    // Stimuli
    initial begin
        $display("Start tests...");
        $dumpfile("dump.vcd");
        $dumpvars(0);

        a = 0; b = 0; c_in = 0; 
        #5;
        a = 0; b = 0; c_in = 1; 
        #5;
        a = 0; b = 1; c_in = 0; 
        #5;
        a = 0; b = 1; c_in = 1; 
        #5;
        a = 1; b = 0; c_in = 0; 
        #5;
        a = 1; b = 0; c_in = 1; 
        #5;
        a = 1; b = 1; c_in = 0; 
        #5;
        a = 1; b = 1; c_in = 1; 
        #5;
        $finish;
    end
endmodule