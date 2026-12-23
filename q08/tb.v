module tb ();
    // Signs Declaration
    reg a, b, b_in;
    wire d, b_out;

    // DUT
    full_subtractor dut(
        .a(a), .b(b), .b_in(b_in),
        .d(d), .b_out(b_out)
    );
    // Stimuli
    initial begin
        $display("Start tests...");
        $dumpfile("dump.vcd");
        $dumpvars(0);

        a = 0; b = 0; b_in = 0;
        #5;
        a = 0; b = 0; b_in = 1;
        #5;
        a = 0; b = 1; b_in = 0;
        #5;
        a = 0; b = 1; b_in = 1;
        #5;
        a = 1; b = 0; b_in = 0;
        #5;
        a = 1; b = 0; b_in = 1;
        #5;
        a = 1; b = 1; b_in = 0;
        #5;
        a = 1; b = 1; b_in = 1;
        #5;

        $finish;
    end
endmodule