module data_memory(
input wire clk,
input wire write_enable,
input wire [31:0] address,
input wire [31:0] data_write,
output wire [31:0] data_read

);

    reg [31:0] ram [0:1023];



    always@(posedge clk)begin
    
        if(write_enable)begin
            ram[address[31:2]] <= data_write;
        end

    end

    assign data_read = ram[address[31:2]];

endmodule