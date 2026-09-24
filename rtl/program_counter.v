module program_counter(
    input wire clk,
    input wire reset,
    input wire [31:0] pc_im_in,
    output reg [31:0] pc_out

);

    always@(posedge clk or posedge reset)begin
        
        if(reset)begin
            pc_out <= 0;
        end else begin 
            pc_out <= pc_im_in;
        end

    end

endmodule