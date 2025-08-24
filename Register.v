module Register (add1, add2, w_add, RegWrite, RegWriteData, clk, rst, rs1, rs2);

    input [4:0] add1, add2, w_add;
    input [31:0] RegWriteData;
    input RegWrite;
    input rst, clk;
    output signed [31:0] rs1, rs2;

    reg signed [31:0] register [0:31];

    always @(posedge clk) begin
        if(RegWrite) 
            register[w_add] <= RegWriteData;        
    end

    assign rs1 = ~rst ? 32'b0 : register[add1];
    assign rs2 = ~rst ? 32'b0 : register[add2];

    initial begin
        // register[0] = 32'd5;
        register[1] = 32'd10;
        register[2] = 32'd17;
        // register[3] = 32'd13;
    end


endmodule //Register