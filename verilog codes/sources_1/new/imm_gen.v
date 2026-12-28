`timescale 1ns / 1ps

module imm_gen(
    input [31:0] instr_memory,
    output reg [31:0] imm_val_r
);

    wire [6:0] opcode = instr_memory[6:0];

    always @(*) begin
        case(opcode)
            7'b0010011, // I-type ALU
            7'b0000011: // Load
                imm_val_r = {{20{instr_memory[31]}}, instr_memory[31:20]};
            7'b0100011: // S-type Store
                imm_val_r = {{20{instr_memory[31]}}, instr_memory[31:25], instr_memory[11:7]};
            7'b1100011: // B-type Branch
                imm_val_r = {{19{instr_memory[31]}}, instr_memory[31], instr_memory[7], instr_memory[30:25], instr_memory[11:8], 1'b0};
            7'b0110111: // LUI
                imm_val_r = {instr_memory[31:12], 12'b0};
            7'b1101111: // JAL
                imm_val_r = {{11{instr_memory[31]}}, instr_memory[31], instr_memory[19:12], instr_memory[20], instr_memory[30:21], 1'b0};
            default:
                imm_val_r = 32'd0;
        endcase
    end
              
endmodule