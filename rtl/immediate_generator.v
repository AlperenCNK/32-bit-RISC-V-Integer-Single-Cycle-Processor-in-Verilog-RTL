module immediate_generator(
input wire [31:0] instruction,
input wire [3:0] imm_src,
output reg [31:0] imm_out
);


localparam R_TYPE = 4'b0000;
localparam I_TYPE = 4'b0001;
localparam S_TYPE = 4'b0010;
localparam U_TYPE = 4'b0011;
localparam B_TYPE = 4'b0100;
localparam J_TYPE = 4'b0101;


always @(*) begin
    
    case(imm_src)

        R_TYPE : begin
            imm_out = 0;
        end


        I_TYPE : begin
            imm_out = {{20{instruction[31]}},instruction[31:20]};
        end


        S_TYPE : begin
            imm_out = {{20{instruction[31]}},instruction[31:25] , instruction[11:7]};
        end


        U_TYPE : begin
            imm_out ={instruction[31:12] , 12'b0};
        end


        B_TYPE : begin
            imm_out = {{19{instruction[31]}} ,instruction[31],instruction[7], instruction[30:25] , instruction[11:8] , 1'b0};
        end


        J_TYPE : begin
            imm_out = {{11{instruction[31]}} , instruction[31] , instruction[19:12] , instruction[20], instruction[30:21] , 1'b0};
        end


        default : begin
            imm_out = 0;
        end


    endcase

end

endmodule