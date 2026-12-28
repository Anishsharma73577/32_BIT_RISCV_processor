`timescale 1ns / 1ps

module instruction_fetch_unit(
    input clk,
    input reset,
    input [31:0] imm_address,
    input [31:0] imm_address_jump,
    input beq,
    input bneq,
    input bge,
    input blt,
    input jump,
    output reg [31:0] pc,
    output reg [31:0] current_pc
);

    always @(posedge clk) begin
        if (reset) begin
            pc         <= 32'd0;
            current_pc <= 32'd0;
        end
        else if (beq || bneq || bge || blt) begin
            pc         <= pc + imm_address;
            current_pc <= pc + 32'd4;
        end
        else if (jump) begin
            pc         <= pc + imm_address_jump;
            current_pc <= current_pc;
        end
        else begin
            pc         <= pc + 32'd4;
            current_pc <= pc + 32'd4;
        end
    end

endmodule