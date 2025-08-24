module PC(PC_nxt, PC, clk, rst);

    input signed [31:0] PC_nxt;
    output reg signed [31:0] PC;
    input clk, rst;

    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            PC <= {32{1'b0}};
        end
        else if(rst) begin
            PC <= PC_nxt;
        end        
    end    
endmodule
