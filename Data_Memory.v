module Data_Memory (Data_Mem_Add, clk, MemWrite, MemRead, MemWriteData, MemReadData, rs1, ALUresult);

    input  [4:0] Data_Mem_Add;
    input  clk, MemWrite, MemRead;
    input  signed [31:0] MemWriteData;
    input  [31:0] ALUresult;
    output signed [31:0] MemReadData;
    input  [31:0] rs1;

    wire [31:0] Read_Add;

    reg signed [31:0] mem [0:31];
    assign Read_Add = ALUresult;

    initial begin
        mem[0] = 32'd21;
        // mem[9] = 32'd50;
        mem[2] = 32'd8;
        mem[6] = 32'd23;
    end

    assign MemReadData = MemRead ? mem[Read_Add[31:2]] : 32'b0;

    always @(posedge clk) begin
        if(MemWrite)
            mem[Data_Mem_Add] <= MemWriteData;
    end

endmodule //Data_Memory