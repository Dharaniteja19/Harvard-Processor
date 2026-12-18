# 8-bit Harvard processor in Verilog

**Joint academic project · Repository maintained by M. Dharani Teja**

[![Processor simulation](https://github.com/Dharaniteja19/Harvard-Processor/actions/workflows/import.yml/badge.svg)](https://github.com/Dharaniteja19/Harvard-Processor/actions/workflows/import.yml)

A Verilog processor with separate instruction and data memories. This repository focuses on the **non-pipelined core** and its self-checking Icarus Verilog regression.

This edition corrects subtraction and unsigned division, resolves build conflicts, prevents writes during program loading and adds automated checks.

## Results

| Run | What it verifies |
| --- | --- |
| [Original assignment](docs/harvard-results/README.md) | The waveform shows the sum of three complex numbers. R7 holds the real component (111) and R8 holds the imaginary component (84). The gallery also includes Genus synthesis and Innovus physical design screenshots for the 45 nm project. |
| [Current RTL regression](tb.v) | A different program produces R7 = 15 and R8 = 21. The testbench checks 32 instructions and all 65,536 input pairs for SUB, MUL and DIV. |

The assignment screenshots document the original design. The current regression checks RTL behavior only.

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

## Instruction format

![Original 32-bit instruction field diagram](docs/instruction_format.png)

## Instruction set

![Original opcode and instruction table](docs/instruction_set.png)

> **Implementation note** — The original diagrams show the design intent. The current core has a single 8-bit write port. For MUL, use bits 25–21 for the destination and expect the low byte of the product.

### Implemented instruction reference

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

## ALU design

| Unit | Function |
| --- | --- |
| Carry lookahead adder and subtractor | Addition and two’s-complement subtraction. A carry out during subtraction indicates no unsigned borrow. |
| Wallace tree multiplier | Computes the full 16-bit product from two 8-bit operands. |
| Non-restoring divider | Uses eight stages and a 9-bit partial remainder for unsigned division. |
| Logic unit | OR, XOR, NAND, NOR, XNOR and NOT. |
| Barrel shifters | Logical left and right shifts by zero through seven positions. |

## RTL modules

| Source | Responsibility |
| --- | --- |
| [Top level](Top_Level_Module.v) | Integrates the datapath, advances the program counter and controls writes. |
| [Fetch unit](rtl/Fetch_unit.v) | Stores 64 program words and fetches the selected instruction. |
| [Decode unit](rtl/decode_unit.v) | Selects source registers and routes operands. |
| [Register file](rtl/register_file.v) | Provides two read ports and one write port for 32 registers. |
| [ALU](rtl/alu/ALU.v) | Selects arithmetic, logic and shift results. |
| [Data memory](rtl/data_memory.v) | Reads and writes 256 byte addresses. |
| [Writeback](rtl/writeback_unit.v) | Selects the result and destination for each instruction. |
| [Testbench](tb.v) | Loads a program and checks the processor and arithmetic units. |

## Design and simulation tools

The original project used **Cadence SimVision** for waveform analysis, **Genus** for RTL synthesis and **Innovus** for physical design. The automated tests in this repository use **Icarus Verilog**.

## Run the tests

Install Icarus Verilog and open the repository root. In Bash or Windows Command Prompt, run

```sh
iverilog -g2012 -Irtl -Irtl/alu -I"rtl/alu/non pipelined" -s tb_top -o cpu.vvp Top_Level_Module.v tb.v && vvp cpu.vvp
```

The testbench exits with a nonzero status on a mismatch or simulation timeout. Expected output includes

```text
R7=15 R8=21 R9=1 D0=21 R12=21
PASS: 32 instructions, 17 defined opcodes and one reserved opcode
PASS: 65536 operand pairs for SUB, MUL and DIV
```

The first 14 instructions add three pairs of values, divide 21 by 15, store 21 and load it back. The remaining instructions exercise arithmetic, logic, shifts, address 255 and a reserved opcode. Separate unit checks compare subtraction and carry, the full product, and the quotient and remainder against reference arithmetic for every pair of 8-bit inputs.

## Project guide

- [Complex addition example](program/description.md) describes a separate assembly exercise with a different register allocation.
- [Pipelined experiments](rtl/alu/pipelined/) and [standalone benches](tb/) are separate from the tested core. Compiling all sources together can introduce duplicate module names.

Simulation covers the checks above. Physical timing, synthesis and FPGA operation have not been verified in this edition.


## Future improvements

- Integrate the pipelined units and add hazard detection.
- Add branches, jumps and interrupts.
- Explore cache memory and FPGA implementation.

## Maintainer

[M. Dharani Teja](https://github.com/Dharaniteja19) · Digital design, FPGA implementation and embedded systems.
