`timescale 1ns/1ps
`include "top.sv"

module DDS_tb;
    logic clk = 1'b0;
    logic BOOT = 1'b0;
    logic [15:0] dac_sample;

    top dut (
        .clk  (clk),
        .BOOT (BOOT)
    );

    assign dac_sample = dut.dac_sample;

    initial begin
        $dumpfile("DDS.vcd");
        $dumpvars(0, DDS_tb);
        #75_000_000;
        $finish;
    end

    always begin
        #41.667
        clk = ~clk;
    end

endmodule
