module register_file(
    input wire [4:0] register_source_1,
    input wire [4:0] register_source_2,
    input wire [4:0] register_destination,
    input wire [31:0] write_data,
    input wire write_enable,
    input wire clk,
    output wire [31:0] read_data_1,
    output wire [31:0] read_data_2
);


    reg [31:0] reg_mem [0:31];

    assign read_data_1 = (register_source_1 == 5'b00000) ? 32'b0 : reg_mem[register_source_1];
    assign read_data_2 = (register_source_2 == 5'b00000) ? 32'b0 : reg_mem[register_source_2];


    always@(posedge clk)begin
        
        if(write_enable && register_destination != 5'b00000 )begin
            reg_mem[register_destination] <= write_data;
        end

    end


endmodule