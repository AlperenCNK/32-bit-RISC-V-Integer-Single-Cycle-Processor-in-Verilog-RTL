module instruction_memory(
    input wire [31:0] pc_out,
    output wire [31:0] im_out
);

    reg [31:0] memory [0:1023];

    initial begin
        
        $readmemh("program.hex",memory);

    end


    assign im_out = memory[pc_out >> 2];

endmodule