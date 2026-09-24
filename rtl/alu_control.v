module alu_control(
input wire [1:0] alu_op,
input wire [2:0] funct3,
input wire funct7_5,
output reg [3:0] operator
);


    localparam ADD = 4'b0000;
    localparam SUB = 4'b0001;
    localparam AND = 4'b0010;
    localparam OR = 4'b0011;
    localparam XOR = 4'b0100;
    localparam SLL = 4'b0101;
    localparam SRL = 4'b0111;
    localparam SRA = 4'b1000;
    localparam SLT = 4'b1001;
    localparam SLTU = 4'b1010;


    localparam ADD_ALU_OP = 2'b00;
    localparam SUB_ALU_OP = 2'b01;
    localparam FNC_ALU_OP = 2'b10;




    always@(*)begin
        
        case(alu_op)

            ADD_ALU_OP : begin
                operator = ADD;
            end


            SUB_ALU_OP : begin
                operator = SUB;
            end


            FNC_ALU_OP : begin
                
                case(funct3)

                    3'b111 : begin
                        operator = AND;
                    end

                    3'b110 : begin
                        operator = OR;
                    end

                    3'b000 : begin
                        if (funct7_5) begin
                            operator = SUB;
                        end else begin
                            operator = ADD;
                        end
                    end

                    3'b001 : begin
                        operator = SLL;
                    end

                    3'b010 : begin
                        operator = SLT;
                    end

                    3'b011 : begin
                        operator = SLTU;
                    end

                    3'b100 : begin
                        operator = XOR;
                    end

                    3'b101 : begin
                        if (funct7_5) begin
                            operator = SRA;
                        end else begin
                            operator = SRL;
                        end
                    end

                    default : begin
                        operator = ADD;
                    end

                endcase


            end


            default : begin
                operator = ADD;
            end

        endcase


    end


endmodule