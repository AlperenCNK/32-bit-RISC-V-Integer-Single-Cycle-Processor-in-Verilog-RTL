module alu(
input wire [31:0] operand_1,
input wire [31:0] operand_2,
input wire [3:0] operator,
output reg [31:0] result,
output reg is_zero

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



    always @(*) begin
        
        case(operator)

            ADD : begin
                
                result = operand_1 + operand_2;
                
            end


            SUB : begin
                
                result = operand_1 - operand_2;

            end


            AND : begin
                
                result = operand_1 & operand_2;

            end


            OR : begin
                
                result = operand_1 | operand_2;

            end


            XOR : begin
                
                result = operand_1 ^ operand_2;

            end


            SLL : begin
                
                result = operand_1 << operand_2[4:0];

            end


            SRL : begin
                
                result = operand_1 >> operand_2[4:0];

            end

            SRA : begin
                
                result = $signed(operand_1) >>> operand_2[4:0];

            end


            SLT : begin
                
                result = ($signed(operand_1) < $signed(operand_2)) ? 1 : 0;

            end


            SLTU : begin
                
                result = (operand_1 < operand_2) ? 1 : 0;

            end

            default : begin
                
                result = 0;

            end

        endcase

        is_zero = ~(|result);

    end



endmodule