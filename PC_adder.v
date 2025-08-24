module PC_adder (PC, PCPlus4, clk, rst, PCSrc, PC_nxt);

    input signed [31:0] PC, PC_nxt;
    input clk, rst, PCSrc;
    output signed [31:0] PCPlus4;

    assign PCPlus4 = !rst ? 32'd0 : (PCSrc ? (PC_nxt+3'b100) : (PC+3'b100));

endmodule //PC_adder