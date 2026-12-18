# Standalone simulations

Run from the repository root with Python 3.9+ and Icarus Verilog on PATH.

```sh
python tb/run.py
```

The runner builds each test separately in a temporary directory because the
pipeline experiments share module names with the non-pipelined core. On
Windows with the Icarus 12 layout, it uses ivlpp and ivl directly to avoid
a driver crash. For the pipelined multiplier it stages the existing
cin-capable cla_wallance_tree.v as cla.v in that temporary directory.

The three shifter tests cover 256 inputs and eight shift amounts. The
ALU test exercises all 64 opcode values with 1,024 operand pairs each.
The two adders, two multipliers and two dividers each check all 65,536
input pairs. The pipelined tests check reset, consecutive inputs and the
final outputs after draining the pipeline. Both dividers use the core's
divide-by-zero convention (quotient 255, remainder equal to dividend).

## Pipelined divider

The divider accepts one unsigned operand pair per clock and produces the
result on the eighth rising edge, counting the input edge as the first.
The partial remainder uses nine bits to preserve its sign for the full
eight-bit divisor range. The final stage restores a negative remainder
using the divisor delayed with that input.

All ten standalone tests passed locally after the fix. The pipelined
divider had zero mismatches across 65,536 input pairs, including the former
failure 0 / 129 (quotient 0, remainder 0).

The Processor simulation workflow runs the [root testbench](../tb.v)
separately. Run the command above to check the standalone units.
