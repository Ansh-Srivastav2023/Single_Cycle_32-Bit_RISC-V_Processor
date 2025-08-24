module PC_target (PC, ImmExt, PCtarget);

    input signed [31:0] PC, ImmExt;
    output signed [31:0] PCtarget;

    assign PCtarget = PC + ImmExt;

endmodule //PC_target