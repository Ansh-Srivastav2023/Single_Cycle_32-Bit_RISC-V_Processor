`include "Inst_Mem.v"
`include "PC.v"
`include "PC_adder.v"
`include "PC_target.v"
`include "Multiplexer.v"
`include "ALU.v"
`include "Register.v"
`include "Control_Unit.v"
`include "Data_Memory.v"
`include "Imm_Extend.v"

module Top_Module(clk, rst);

    input clk, rst;

    wire signed [31:0] PC_nxt, PC, PCPlus4;
    wire PCSrc;
    wire [31:0] instruction;  
    
    wire signed [31:0] rs1, rdB, rs2;
    wire [3:0] ALUControl;
    wire signed [31:0] ALUresult;
    wire Carry, ALUSrc;

    wire RegWrite, Zero;

    wire MemWrite, MemRead, Branch, Jump, JumpReg;
    wire [1:0] ImmType, ResultSrc;

    wire signed [31:0] ImmExt, PCtarget;

    wire signed [31:0] MemReadData, Result;

    Inst_Mem Inst_Mem (.PC(PC), .rst(rst), .instruction(instruction));
    PC PC1 (.PC_nxt(PC_nxt), .PC(PC), .clk(clk), .rst(rst));
    PC_adder PC_adder (.PC(PC), .PCPlus4(PCPlus4), .clk(clk), .rst(rst), .PCSrc(PCSrc), .PC_nxt(PC_nxt));
    Multiplexer Multiplex_PC (.A(PCPlus4), .B(PCtarget), .sel(PCSrc), .Out(PC_nxt));


    ALU ALU(.rdA(rs1), .rdB(rdB), .ALUControl(ALUControl), .ALUresult(ALUresult), .Carry(Carry), .Zero(Zero));
    Multiplexer Multiplex_ALU (.A(rs2), .B(ImmExt), .sel(ALUSrc), .Out(rdB));


    Register Register (.add1(instruction[19:15]), .add2(instruction[24:20]), .w_add(instruction[11:7]), .RegWrite(RegWrite), .RegWriteData(Result), .clk(clk), .rst(rst), .rs1(rs1), .rs2(rs2));


    Control_Unit Control_Unit(.opcode(instruction[6:0]), .funct3(instruction[14:12]), .funct7(instruction[31:25]), .RegWrite(RegWrite), .MemWrite(MemWrite), .MemRead(MemRead), .ALUSrc(ALUSrc), .PCSrc(PCSrc), .ResultSrc(ResultSrc), .Branch(Branch), .Jump(Jump), .JumpReg(JumpReg), .ImmType(ImmType), .ALUControl(ALUControl), .Zero(Zero));


    Imm_Extend Imm_Extend(.instruction(instruction), .ImmType(ImmType), .ImmExt(ImmExt));
    PC_target PC_target (.PC(PC), .ImmExt(ImmExt), .PCtarget(PCtarget));


    Data_Memory Data_Memory(.Data_Mem_Add(instruction[19:15]), .ALUresult(ALUresult), .clk(clk), .MemWrite(MemWrite), .MemRead(MemRead), .MemWriteData(ALUresult), .MemReadData(MemReadData), .rs1(rs1));
    Multiplexer Multiplex_Mem(.A(ALUresult), .B(MemReadData), .sel(ResultSrc[0]), .Out(Result));

endmodule //Top_Module
