`timescale 1ps/1ps
`include "Top_Module.v"

module Testbench;

    reg clk, rst;
    Top_Module uut(clk, rst);
    always #5 clk = ~clk;

    initial begin
        clk = 1'b1;
        rst = 1'b1;

        #2 rst = ~rst;
        #2 rst = ~rst;
        #200 $finish;
    end

    initial begin
        $monitor(uut.Register.register[5]);
    end

    initial begin
        $dumpfile("RISC_V.vcd");
        $dumpvars(0, Testbench);
    end
endmodule //testbench