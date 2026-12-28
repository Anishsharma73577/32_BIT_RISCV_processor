`timescale 1ns / 1ps

module top_riscv(
    input clk,
    input reset,
    output [31:0] pc_out,
    output [31:0] instr_out,
    output [31:0] alu_result_out
);

    wire [31:0] pc;
    wire [31:0] instruction_out;
    wire [5:0]  alu_control;
    wire        mem_to_reg;
    wire        bneq_control;
    wire        beq_control;
    wire        bgeq_control;
    wire        blt_control;
    wire        jump;
    wire [4:0]  read_data_addr_dm;
    wire [31:0] imm_val;
    wire        lb;
    wire        sw;
    wire        lui_control;
    wire        reg_write;
    wire [31:0] imm_val_branch_top;
    wire [31:0] imm_val_lui;
    wire [31:0] imm_val_jump;
    wire [31:0] current_pc;
    wire        beq, bneq, bge, blt;

    instruction_fetch_unit ifu (
        .clk(clk),
        .reset(reset),
        .imm_address(imm_val_branch_top),
        .imm_address_jump(imm_val_jump),
        .beq(beq),
        .bneq(bneq),
        .bge(bge),
        .blt(blt),
        .jump(jump),
        .pc(pc),
        .current_pc(current_pc)
    );

    instruction_memory imu (
        .clk(clk),
        .pc(pc),
        .reset(reset),
        .instruction_code(instruction_out)
    );

    control_unit cu (
        .reset(reset),
        .funct7(instruction_out[31:25]),
        .funct3(instruction_out[14:12]),
        .opcode(instruction_out[6:0]),
        .alu_control(alu_control),
        .lb(lb),
        .mem_to_reg(mem_to_reg),
        .bneq_control(bneq_control),
        .beq_control(beq_control),
        .bgeq_control(bgeq_control),
        .blt_control(blt_control),
        .jump(jump),
        .sw(sw),
        .lui_control(lui_control),
        .reg_write(reg_write)
    );

    data_path dpu (
        .clk(clk),
        .rst(reset),
        .read_reg_num1(instruction_out[19:15]),
        .read_reg_num2(instruction_out[24:20]),
        .write_reg_num1(instruction_out[11:7]),
        .alu_control(alu_control),
        .jump(jump),
        .beq_control(beq_control),
        .bne_control(bneq_control),
        .imm_val(imm_val),
        .shamt(instruction_out[24:20]),
        .lb(lb),
        .sw(sw),
        .bgeq_control(bgeq_control),
        .blt_control(blt_control),
        .lui_control(lui_control),
        .reg_write(reg_write),
        .imm_val_lui(imm_val_lui),
        .read_data_addr_dm(read_data_addr_dm),
        .alu_result_out(alu_result_out),
        .beq(beq),
        .bneq(bneq),
        .bge(bge),
        .blt(blt)
    );

    assign imm_val            = {{20{instruction_out[31]}}, instruction_out[31:20]};
    assign imm_val_branch_top = {{19{instruction_out[31]}}, instruction_out[31], instruction_out[7], instruction_out[30:25], instruction_out[11:8], 1'b0};
    assign imm_val_lui        = {instruction_out[31:12], 12'b0};
    assign imm_val_jump       = {{11{instruction_out[31]}}, instruction_out[31], instruction_out[19:12], instruction_out[20], instruction_out[30:21], 1'b0};

    assign pc_out    = pc;
    assign instr_out = instruction_out;

endmodule