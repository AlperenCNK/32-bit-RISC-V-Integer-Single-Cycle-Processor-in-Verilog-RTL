module data_path(
input wire clk,
input wire reset

);

wire [31:0] w_pc_current;
wire [31:0] w_pc_next;
wire [31:0] w_pc_plus_4;
wire [31:0] w_pc_target;

wire w_pc_src;

wire [31:0] w_imm_value;


wire [31:0] w_instruction;


wire w_cu_register_write_enable;
wire w_cu_alu_src;
wire w_cu_memory_read;
wire w_cu_memory_write;
wire w_cu_memory_to_register;
wire w_cu_branch;
wire w_cu_jump;
wire [3:0]  w_cu_imm_src;
wire [1:0] w_cu_alu_op;


wire [31:0] w_read_data_1;
wire [31:0] w_read_data_2;
wire [31:0] w_write_data;
wire w_write_data_is_zero;

wire [3:0] w_operator;

wire [31:0] w_alu_operand_2;

wire [31:0] w_memory_read_data;

wire [31:0] w_alu_result;

program_counter pc_co(
.clk(clk),
.reset(reset),
.pc_im_in(w_pc_next),
.pc_out(w_pc_current)
);

assign w_pc_plus_4 = w_pc_current + 32'd4;
assign w_pc_target = w_pc_current + w_imm_value;
assign w_pc_next = w_pc_src ? w_pc_target : w_pc_plus_4;


instruction_memory inst_mem(
.pc_out(w_pc_current),
.im_out(w_instruction)
);

control_unit cu(
.opcode(w_instruction[6:0]),
.register_write_enable(w_cu_register_write_enable),
.alu_src(w_cu_alu_src),
.memory_read(w_cu_memory_read),
.memory_write(w_cu_memory_write),
.memory_to_register(w_cu_memory_to_register),
.branch(w_cu_branch),
.jump(w_cu_jump),
.imm_src(w_cu_imm_src),
.alu_op(w_cu_alu_op)
);

register_file reg_fil(
.register_source_1(w_instruction[19:15]),
.register_source_2(w_instruction[24:20]),
.register_destination(w_instruction[11:7]),
.write_data(w_write_data),
.write_enable(w_cu_register_write_enable),
.clk(clk),
.read_data_1(w_read_data_1),
.read_data_2(w_read_data_2)
);


immediate_generator im_gen(
.instruction(w_instruction),
.imm_src(w_cu_imm_src),
.imm_out(w_imm_value)
);

alu_control alu_ctrl(
.alu_op(w_cu_alu_op),
.funct3(w_instruction[14:12]),
.funct7_5(w_instruction[30]),
.operator(w_operator)
);


assign w_alu_operand_2 = w_cu_alu_src ? w_imm_value : w_read_data_2;

alu a(
.operand_1(w_read_data_1),
.operand_2(w_alu_operand_2),
.operator(w_operator),
.result(w_alu_result),
.is_zero(w_write_data_is_zero)
);



data_memory dat_mem(
.clk(clk),
.write_enable(w_cu_memory_write),
.address(w_alu_result),
.data_write(w_read_data_2),
.data_read(w_memory_read_data)
);

assign w_write_data = w_cu_memory_to_register ? w_memory_read_data : w_alu_result;
assign w_pc_src = w_cu_branch & w_write_data_is_zero;

endmodule