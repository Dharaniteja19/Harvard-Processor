# 8-bit Harvard processor

[![Processor simulation](https://github.com/Dharaniteja19/Harvard-Processor/actions/workflows/import.yml/badge.svg)](https://github.com/Dharaniteja19/Harvard-Processor/actions/workflows/import.yml)

A Verilog processor with separate instruction and data memories. This repository focuses on the **non-pipelined core** and its self-checking Icarus Verilog regression.

**Original design and diagrams** by Naren. **Verification and integration** maintained by M.Dharani Teja. This edition corrects subtraction and unsigned division, resolves build conflicts, prevents writes during program loading and adds automated checks.

## Run the tests

From the repository root with Icarus Verilog installed, run

```sh
iverilog -g2012 -Irtl -Irtl/alu -I"rtl/alu/non pipelined" -s tb_top -o cpu.vvp Top_Level_Module.v tb.v
vvp cpu.vvp
```

The testbench exits with a nonzero status on a mismatch or simulation timeout. Expected output includes

```text
R7=15 R8=21 R9=1 D0=21 R12=21
PASS: 32 instructions, 17 defined opcodes and one reserved opcode
PASS: 65536 operand pairs for SUB, MUL and DIV
```

The first 14 instructions add three pairs of values, divide 21 by 15, store 21 and load it back. The remaining instructions exercise arithmetic, logic, shifts, address 255 and a reserved opcode. Separate unit checks compare subtraction and carry, the full product, and the quotient and remainder against reference arithmetic for every pair of 8-bit inputs.

## Datapath

![Original processor architecture](docs/architecture.png)

| Resource | Implementation |
| --- | --- |
| Instruction memory | 64 × 32 bits |
| Program counter | 6 bits, wraps after address 63 |
| Register file | 32 × 8 bits |
| Data memory | 256 × 8 bits |
| Register writeback | One 8-bit result per instruction |

Assert reset to clear the program counter and instruction write pointer. Deassert reset and hold `instr_write_en` high to load one word per rising edge. Lower it to execute from address zero after loading. Reset does not clear RAM or registers. Initialize values before reading them. There is no halt instruction, so stop the clock at the end of the program or fill unused words with reserved opcodes.

## Instruction reference

Bits 31 through 26 select the opcode. A and B read registers selected by bits 9 through 5 and 4 through 0 respectively. Arithmetic results wrap to eight bits. Unused fields should be zero.

| Opcode | Operation | Result | Destination bits |
| --- | --- | --- | --- |
| 0 | MOV immediate | Bits 7 through 0 | 25–21 |
| 1 | MOV register | B | 25–21 |
| 2 | LOAD | Memory at address in bits 7–0 | 25–21 |
| 3 | STORE | B to data memory | Address in 25–18 |
| 4 / 5 | ADD / SUB | A + B / A − B | 20–16 |
| 6 | NEG | −B | 20–16 |
| 7 | MUL | Low byte of A × B | **25–21** |
| 8 | DIV | Unsigned quotient of A divided by B | 20–16 |
| 9 / 10 | OR / XOR | Bitwise OR / XOR | 20–16 |
| 11 / 12 / 13 | NAND / NOR / XNOR | Bitwise inverted AND / OR / XOR | 20–16 |
| 14 | NOT | Bitwise complement of B | 20–16 |
| 15 / 16 | LSL / LSR | Logical shift of A by the low three bits of B | 20–16 |
| 17–63 | Reserved | No register or data memory write | — |

The ALU computes a 16-bit product, but the core writes only its low byte. Division by zero returns 255 with the dividend as the internal remainder. Only the quotient reaches the register file.

## Project guide

- [Top-level processor](Top_Level_Module.v) connects the [RTL modules](rtl/) and selects the non-pipelined ALU.
- [Testbench](tb.v) contains the executable program and arithmetic checks.
- [Complex addition example](program/description.md) describes a separate assembly exercise with a different register allocation.
- [Original format diagram](docs/instruction_format.png) and [instruction table](docs/instruction_set.png) are design references. Use the table above for implemented writeback behavior, particularly MUL.
- [Pipelined experiments](rtl/alu/pipelined/) and [standalone benches](tb/) are separate from the tested core. Compiling all sources together can introduce duplicate module names.

Simulation covers the checks above. Physical timing, synthesis and FPGA operation have not been verified in this edition.
