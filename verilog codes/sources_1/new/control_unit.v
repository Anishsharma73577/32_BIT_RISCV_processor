`timescale 1ns / 1ps

module control_unit(
    input reset,
    input [6:0] funct7,
    input [2:0] funct3,
    input [6:0] opcode,
    output reg [5:0] alu_control,
    output reg lb,
    output reg mem_to_reg,
    output reg bneq_control,
    output reg beq_control,
    output reg bgeq_control,
    output reg blt_control,
    output reg jump,
    output reg sw,
    output reg lui_control,
    output reg reg_write
);

    always @(*) begin
        // Default values to avoid latches
        alu_control  = 6'b000000;
        lb           = 1'b0;
        mem_to_reg   = 1'b0;
        bneq_control = 1'b0;
        beq_control  = 1'b0;
        bgeq_control = 1'b0;
        blt_control  = 1'b0;
        jump         = 1'b0;
        sw           = 1'b0;
        lui_control  = 1'b0;
        reg_write    = 1'b0;

        if (reset) begin
            alu_control = 6'b000000;
        end
        else begin
            case(opcode)
                // R-TYPE
                7'b0110011: begin
                    reg_write = 1'b1;
                    case(funct3)
                        3'b000: begin
                            if (funct7 == 7'b0000000)      alu_control = 6'b000001; // ADD
                            else if (funct7 == 7'b0100000) alu_control = 6'b000010; // SUB (32)
                        end
                        3'b001: if (funct7 == 7'b0000000) alu_control = 6'b000011; // SLL
                        3'b010: if (funct7 == 7'b0000000) alu_control = 6'b000100; // SLT
                        3'b011: if (funct7 == 7'b0000000) alu_control = 6'b000101; // SLTU
                        3'b100: if (funct7 == 7'b0000000) alu_control = 6'b000110; // XOR
                        3'b101: begin
                            if (funct7 == 7'b0000000)      alu_control = 6'b000111; // SRL
                            else if (funct7 == 7'b0100000) alu_control = 6'b001000; // SRA (32)
                        end
                        3'b110: if (funct7 == 7'b0000000) alu_control = 6'b001001; // OR
                        3'b111: if (funct7 == 7'b0000000) alu_control = 6'b001010; // AND
                    endcase
                end

                // I-TYPE (ALU Immediate)
                7'b0010011: begin
                    reg_write = 1'b1;
                    case(funct3)
                        3'b000: alu_control = 6'b001011; // ADDI
                        3'b001: alu_control = 6'b001100; // SLLI
                        3'b010: alu_control = 6'b001101; // SLTI
                        3'b011: alu_control = 6'b001110; // SLTIU
                        3'b100: alu_control = 6'b001111; // XORI
                        3'b101: alu_control = 6'b010000; // SRLI
                        3'b110: alu_control = 6'b010001; // ORI
                        3'b111: alu_control = 6'b010010; // ANDI
                    endcase
                end

                // I-TYPE (Load)
                7'b0000011: begin
                    lb         = 1'b1;
                    mem_to_reg = 1'b1;
                    reg_write  = 1'b1;
                    case(funct3)
                        3'b000: alu_control = 6'b010011; // LB
                        3'b001: alu_control = 6'b010100; // LH
                        3'b010: alu_control = 6'b010101; // LW
                        3'b100: alu_control = 6'b010110; // LBU
                        3'b101: alu_control = 6'b010111; // LHU
                    endcase
                end

                // S-TYPE (Store)
                7'b0100011: begin
                    sw = 1'b1;
                    case(funct3)
                        3'b000: alu_control = 6'b011000; // SB
                        3'b001: alu_control = 6'b011001; // SH
                        3'b010: alu_control = 6'b011010; // SW
                    endcase
                end

                // B-TYPE (Branch)
                7'b1100011: begin
                    case(funct3)
                        3'b000: begin alu_control = 6'b011011; beq_control  = 1'b1; end // BEQ
                        3'b001: begin alu_control = 6'b011100; bneq_control = 1'b1; end // BNE
                        3'b100: begin alu_control = 6'b100000; blt_control  = 1'b1; end // BLT
                        3'b101: begin alu_control = 6'b011111; bgeq_control = 1'b1; end // BGE
                    endcase
                end

                // U-TYPE (LUI)
                7'b0110111: begin
                    alu_control = 6'b100001;
                    lui_control = 1'b1;
                    reg_write   = 1'b1;
                end

                // J-TYPE (JAL)
                7'b1101111: begin
                    alu_control = 6'b100010;
                    jump        = 1'b1;
                    reg_write   = 1'b1;
                end
            endcase
        end
    end

endmodule