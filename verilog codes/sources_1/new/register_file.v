`timescale 1ns / 1ps

module register_file(
    input clk,
    input rst,
    input [4:0] read_reg_num1,
    input [4:0] read_reg_num2,
    input [4:0] write_reg_num1,
    input [31:0] write_data_dm,
    input [31:0] alu_result,
    input lb,
    input lui_control,
    input [31:0] lui_imm_val,
    input jump,
    input reg_write,
    input sw,
    output [31:0] read_data1,
    output [31:0] read_data2,
    output [4:0] read_data_addr_dm,
    output [31:0] data_out_2_dm
);

    reg [31:0] reg_mem [0:31];
    integer i;

    assign read_data_addr_dm = write_reg_num1;
    assign read_data1        = (read_reg_num1 == 5'd0) ? 32'd0 : reg_mem[read_reg_num1];
    assign read_data2        = (read_reg_num2 == 5'd0) ? 32'd0 : reg_mem[read_reg_num2];
    assign data_out_2_dm     = read_data2;

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                reg_mem[i] <= (i == 0) ? 32'd0 : i;
        end
        else if (reg_write && (write_reg_num1 != 5'd0)) begin
            if (lb)
                reg_mem[write_reg_num1] <= write_data_dm;
            else if (lui_control)
                reg_mem[write_reg_num1] <= lui_imm_val;
            else if (!jump)
                reg_mem[write_reg_num1] <= alu_result;
        end
    end

endmodule