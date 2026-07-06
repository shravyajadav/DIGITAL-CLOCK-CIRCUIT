//======================================================
// clock_tb.v
// Testbench for Digital Clock
//======================================================

`timescale 1ns/1ps

module clock_tb;
    reg clk;
    reg reset;

    wire [6:0] seg_sec_ones;
    wire [6:0] seg_sec_tens;
    wire [6:0] seg_min_ones;
    wire [6:0] seg_min_tens;
    wire [6:0] seg_hour_ones;
    wire [6:0] seg_hour_tens;

    // Instantiate DUT
    digital_clock uut(
        .clk(clk),
        .reset(reset),
        .seg_sec_ones(seg_sec_ones),
        .seg_sec_tens(seg_sec_tens),
        .seg_min_ones(seg_min_ones),
        .seg_min_tens(seg_min_tens),
        .seg_hour_ones(seg_hour_ones),
        .seg_hour_tens(seg_hour_tens)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("digital_clock.vcd");
        $dumpvars(0, clock_tb);

        clk = 0;
        reset = 1;
        #20 reset = 0;

        #2000;

        $display("Simulation finished.");
        $finish;
    end
endmodule
