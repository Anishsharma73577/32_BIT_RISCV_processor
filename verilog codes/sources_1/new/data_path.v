`timescale 1ns / 1ps

module data_path(
    input clk,
    input rst,
    input [4:0] read_reg_num1,
    input [4:0] read_reg_num2,
    input [4:0] write_reg_num1,
    input [5:0] alu_control,
    input jump,
    input beq_control,
    input bne_control,
    input [31:0] imm_val,
    input [4:0] shamt,
    input lb,
    input sw,
    input bgeq_control,
    input blt_control,
    input lui_control,
    input reg_write,
    input [31:0] imm_val_lui,
    output [4:0] read_data_addr_dm,
    output [31:0] alu_result_out,
    output beq,
    output bneq,
    output bge,
    output blt
);

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [4:0]  read_data_addr_dm_2;
    wire [31:0] write_data_alu;
    wire [31:0] data_out;
    wire [31:0] data_out_2_dm;

    register_file rfu (
        .clk(clk),
        .rst(rst),
        .read_reg_num1(read_reg_num1),
        .read_reg_num2(read_reg_num2),
        .write_reg_num1(write_reg_num1),
        .write_data_dm(data_out),
        .alu_result(write_data_alu),
        .lb(lb),
        .lui_control(lui_control),
        .lui_imm_val(imm_val_lui),
        .jump(jump),
        .reg_write(reg_write),
        .sw(sw),
        .read_data1(read_data1),
        .read_data2(read_data2),
        .read_data_addr_dm(read_data_addr_dm_2),
        .data_out_2_dm(data_out_2_dm)
    );

    alu alu_unit (
        .src1(read_data1),
        .src2(read_data2),
        .alu_control(alu_control),
        .imm_val_r(imm_val),
        .shamt(shamt),
        .result(write_data_alu)
    );

    data_memory dmu (
        .clk(clk),
        .rst(rst),
        .wr_addr(write_data_alu[4:0]),
        .wr_data(data_out_2_dm),
        .sw(sw),
        .rd_addr(write_data_alu[4:0]),
        .data_out(data_out)
    );

    assign read_data_addr_dm = read_data_addr_dm_2;
    assign alu_result_out    = write_data_alu;

    assign beq  = (write_data_alu == 32'd1 && beq_control == 1'b1);
    assign bneq = (write_data_alu == 32'd1 && bne_control == 1'b1);
    assign bge  = (write_data_alu == 32'd1 && bgeq_control == 1'b1);
    assign blt  = (write_data_alu == 32'd1 && blt_control == 1'b1);

endmodule