`timescale 1ns / 1ps

module top_tb();

    reg clk;
    reg reset;
    wire [31:0] pc_out;
    wire [31:0] instr_out;
    wire [31:0] alu_result_out;

    top_riscv dut (
        .clk(clk),
        .reset(reset),
        .pc_out(pc_out),
        .instr_out(instr_out),
        .alu_result_out(alu_result_out)
    );

    initial begin
        clk = 0;
    end

    always #10 clk = ~clk;

    initial begin
        reset = 1'b1;
        #40;
        reset = 1'b0;
        #500;
        $finish;
    end

    initial begin
        $monitor("Time=%0t | PC=%h | Instr=%h | ALU_Result=%h", $time, pc_out, instr_out, alu_result_out);
    end

endmodule