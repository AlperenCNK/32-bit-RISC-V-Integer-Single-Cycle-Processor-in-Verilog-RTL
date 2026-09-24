module control_unit(
input wire [6:0] opcode,
output reg register_write_enable,
output reg alu_src,
output reg memory_read,
output reg memory_write,
output reg memory_to_register,
output reg branch,
output reg jump,
output reg [3:0] imm_src,
output reg [1:0] alu_op
);

localparam R_TYPE_OP = 7'b0110011;
localparam I_TYPE_IMM_OP =7'b0010011;
localparam I_TYPE_LOAD_OP =7'b0000011;
localparam I_TYPE_JALR_OP =7'b1100111;
localparam S_TYPE_OP =7'b0100011;
localparam B_TYPE_OP =7'b1100011;
localparam J_TYPE_OP =7'b1101111;
localparam U_TYPE_LUI_OP =7'b0110111;
localparam U_TYPE_AUIPC_OP =7'b0010111;


localparam R_TYPE = 4'b0000;
localparam I_TYPE = 4'b0001;
localparam S_TYPE = 4'b0010;
localparam U_TYPE = 4'b0011;
localparam B_TYPE = 4'b0100;
localparam J_TYPE = 4'b0101;

localparam ADD = 2'b00;
localparam SUB = 2'b01;
localparam FNC = 2'b10;


always @(*) begin
    
    register_write_enable = 0;
    alu_src = 0;
    memory_read = 0;
    memory_write = 0;
    memory_to_register = 0;
    branch = 0;
    jump = 0;
    imm_src = 0;
    alu_op = 0;


    case(opcode)

        R_TYPE_OP : begin
            register_write_enable = 1;
            imm_src = R_TYPE;
            alu_op = FNC;
        end


        I_TYPE_IMM_OP : begin
            register_write_enable = 1;
            alu_src = 1;
            imm_src = I_TYPE;
            alu_op = FNC;
        end


        I_TYPE_LOAD_OP : begin
            register_write_enable = 1;
            alu_src = 1;
            memory_read = 1;
            memory_to_register = 1;
            imm_src = I_TYPE;
            alu_op = ADD;
        end


        I_TYPE_JALR_OP : begin
            register_write_enable = 1;
            alu_src = 1;
            jump = 1;
            imm_src = I_TYPE;
            alu_op = ADD;
        end


        S_TYPE_OP : begin
            alu_src = 1;
            memory_write = 1;
            imm_src = S_TYPE;
            alu_op = ADD;
        end


        B_TYPE_OP : begin
            branch = 1;
            imm_src = B_TYPE;
            alu_op = SUB;
        end


        J_TYPE_OP : begin
            register_write_enable = 1;
            jump = 1;
            imm_src = J_TYPE;
        end


        U_TYPE_LUI_OP : begin
            alu_src = 1;
            register_write_enable = 1;
            imm_src = U_TYPE;
            alu_op = ADD;
            
        end


        U_TYPE_AUIPC_OP : begin
            register_write_enable = 1;
            alu_src = 1;
            imm_src = U_TYPE;
            alu_op = ADD;
        end


        default : begin
            
        end



    endcase

end



endmodule