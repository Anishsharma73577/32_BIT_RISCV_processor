`timescale 1ns / 1ps

module instruction_memory(
    input clk,
    input [31:0] pc,
    input reset,
    output [31:0] instruction_code
);

    reg [7:0] memory [0:127];
    integer i;

    assign instruction_code = {memory[pc+3], memory[pc+2], memory[pc+1], memory[pc]};

    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 128; i = i + 1)
                memory[i] <= 8'h00;

            // add: 0x00940333
            memory[3] <= 8'h00; memory[2] <= 8'h94; memory[1] <= 8'h03; memory[0] <= 8'h33;
            // sub: 0x400100b3 (funct7 = 0100000)
            memory[7] <= 8'h40; memory[6] <= 8'h01; memory[5] <= 8'h00; memory[4] <= 8'hb3;
            // sll: 0x00209133
            memory[11] <= 8'h00; memory[10] <= 8'h20; memory[9] <= 8'h91; memory[8] <= 8'h33;
            // xor: 0x00c54ab3
            memory[15] <= 8'h00; memory[14] <= 8'hc5; memory[13] <= 8'h4a; memory[12] <= 8'hb3;
            // srl: 0x00c55ab3
            memory[19] <= 8'h00; memory[18] <= 8'hc5; memory[17] <= 8'h5a; memory[16] <= 8'hb3;
            // or: 0x00d66fb3
            memory[23] <= 8'h00; memory[22] <= 8'hd6; memory[21] <= 8'h6f; memory[20] <= 8'hb3;
            // and: 0x00f778b3
            memory[27] <= 8'h00; memory[26] <= 8'hf7; memory[25] <= 8'h78; memory[24] <= 8'hb3;
            // addi: 0x00a08513
            memory[31] <= 8'h00; memory[30] <= 8'ha0; memory[29] <= 8'h85; memory[28] <= 8'h13;
            // slli: 0x00419313
            memory[35] <= 8'h00; memory[34] <= 8'h41; memory[33] <= 8'h93; memory[32] <= 8'h13;
            // slti: 0x00a12093
            memory[39] <= 8'h00; memory[38] <= 8'ha1; memory[37] <= 8'h20; memory[36] <= 8'h93;
            // srli: 0x00315093
            memory[43] <= 8'h00; memory[42] <= 8'h31; memory[41] <= 8'h50; memory[40] <= 8'h93;
            // ori: 0x00f16093
            memory[47] <= 8'h00; memory[46] <= 8'hf1; memory[45] <= 8'h60; memory[44] <= 8'h93;
            // andi: 0x00f17093
            memory[51] <= 8'h00; memory[50] <= 8'hf1; memory[49] <= 8'h70; memory[48] <= 8'h93;
            // lw: 0x00432283
            memory[55] <= 8'h00; memory[54] <= 8'h43; memory[53] <= 8'h22; memory[52] <= 8'h83;
            // sw: 0x00732823
            memory[59] <= 8'h00; memory[58] <= 8'h73; memory[57] <= 8'h28; memory[56] <= 8'h23;
            // beq: 0x00410063
            memory[63] <= 8'h00; memory[62] <= 8'h41; memory[61] <= 8'h00; memory[60] <= 8'h63;
            // bne: 0x00209463
            memory[67] <= 8'h00; memory[66] <= 8'h20; memory[65] <= 8'h94; memory[64] <= 8'h63;
            // bge: 0x0041d463
            memory[71] <= 8'h00; memory[70] <= 8'h41; memory[69] <= 8'hd4; memory[68] <= 8'h63;
            // lui: 0x123452b7
            memory[75] <= 8'h12; memory[74] <= 8'h34; memory[73] <= 8'h52; memory[72] <= 8'hb7;
            // jal: 0x000080ef
            memory[79] <= 8'h00; memory[78] <= 8'h00; memory[77] <= 8'h80; memory[76] <= 8'hef;
        end
    end

endmodule