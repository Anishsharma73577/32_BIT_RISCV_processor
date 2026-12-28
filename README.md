# 32-Bit Single-Cycle RISC-V (RV32I) Processor

A complete **32-bit Single-Cycle RISC-V (RV32I)** processor designed and verified in **Verilog**. The design implements the core integer instruction set architecture—including arithmetic, logic, immediate, memory load/store, conditional branch, upper-immediate, and unconditional jump instructions—using a modular datapath and control unit.

---

## Project Overview

This processor follows the classic **single-cycle microarchitecture**, meaning every instruction is fetched, decoded, executed, accesses memory (if required), and writes back to the register file within a single clock cycle.

### Key Highlights
- **Architecture:** 32-bit RISC-V (RV32I subset)
- **Design Type:** Single-Cycle Processor
- **Language:** Verilog
- **Verification Tool:** Xilinx Vivado (Behavioral Simulation)
- **Key Features:**
  - Hardwired `x0` register always reading `0` per RISC-V specification.
  - 32-bit sign-extension for I-type, S-type, B-type, and J-type immediates.
  - Separate Instruction Memory (ROM) and Data Memory (RAM) — Harvard-style memory model.
  - Dedicated branch comparison outputs (`beq`, `bneq`, `bge`, `blt`) driving the PC update logic.

---

## System Architecture

The top-level module (`top_riscv`) connects four primary subsystems:

```text
+-----------------------+      +---------------------+      +-------------------+
| Instruction Fetch     |      | Instruction Memory  |      | Control Unit      |
| Unit (IFU)            |----->| (128-byte ROM)      |----->| (opcode/funct3/   |
| pc, current_pc        |  pc  | instruction_out     |      | funct7 decoder)   |
+-----------------------+      +---------------------+      +---------+---------+
          ^                               |                           |
          | imm_address /                 | rs1, rs2, rd, imm         | control signals
          | beq, bneq, bge, blt, jump     v                           v
          |                    +--------------------------------------------+
          +--------------------|              Data Path                     |
                               |  +---------------+      +---------------+  |
                               |  | Register File |----->|     ALU       |  |
                               |  | (32 x 32-bit) |      | (R/I/Branch)  |  |
                               |  +---------------+      +-------+-------+  |
                               |          ^                      |          |
                               |          |   +---------------+  |          |
                               |          +---|  Data Memory  |<-+          |
                               |              | (32 x 32-bit) |             |
                               |              +---------------+             |
                               +--------------------------------------------+
