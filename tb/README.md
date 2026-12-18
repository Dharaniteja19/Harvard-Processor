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

## Known failure in the experimental pipelined divider

The standalone run on the original RTL at e849616 passed nine of ten tests.
The eight-stage divider produced 32,512 mismatches. With dividend 0 and
divisor 129 the expected quotient and remainder are both 0. The observed
values were 254 and 2, including when held steady for 20 cycles. The
runner deliberately returns a failure while these mismatches persist.

The non-pipelined divider and the separate processor regression in
[the root testbench](../tb.v) passed. The Processor simulation workflow
runs that root regression only.
