# Fixed Point Unsigned Complex Addition (a + b + c)

## Problem Statement

Design and implement an 8-bit Harvard processor to compute the sum of three complex numbers:

a = ar + j(ai)  
b = br + j(bi)  
c = cr + j(ci)

## Objective

Compute:

Real Part  = ar + br + cr  
Imag Part  = ai + bi + ci  

## Register Allocation

| Register | Purpose |
|--------|--------|
| R1 | ar |
| R2 | ai |
| R3 | br |
| R4 | bi |
| R5 | cr |
| R6 | ci |
| R7 | temp_real |
| R8 | temp_imag |
| R9 | final_real |
| R10 | final_imag |

## Instruction Sequence

1. ADD R7, R1, R3  
2. ADD R9, R7, R5  
3. ADD R8, R2, R4  
4. ADD R10, R8, R6  

## Execution Flow

- The processor fetches one instruction per cycle
- Decode extracts register addresses
- Register file provides operands
- ALU performs addition
- Results stored back into destination registers

## Example

If:

ar = 10, ai = 5  
br = 3,  bi = 2  
cr = 7,  ci = 1  

Then:

Real = 10 + 3 + 7 = 20  
Imag = 5 + 2 + 1 = 8  

## Output Registers

- Final Real Part → R9  
- Final Imag Part → R10  