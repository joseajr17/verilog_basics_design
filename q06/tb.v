`timescale 1ns/1ps

module tb ();
    // Signs Declaration
    reg a, b;
    wire d, b_out;

    // DUT
    half_subtractor dut(
        .a(a), .b(b),
        .d(d), .b_out(b_out)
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