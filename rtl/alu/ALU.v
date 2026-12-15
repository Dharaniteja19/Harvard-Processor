`include "cla.v"
`include "cla_subtractor.v"
`include "wallance_tree.v"
`include "non_restoring_division_8bit.v"
`include "eight_bit_left_shifter.v"
`include "eight_bit_right_shifter.v"

module alu_8bit (
    input [7:0] A,
    input [7:0] B,
    input [5:0] opcode,   
    output reg [15:0] result,
    output reg carry_out
);

    wire [8:0] add_sum;
    wire add_carry;

    wire [8:0] sub_diff;
    wire sub_carry;

    wire [15:0] mul_product;

    wire [7:0] div_quotient;
    wire [7:0] div_remainder;

    wire [7:0] left_shift_out;
    wire [7:0] right_shift_out;

    // CLA ADD
    eight_bit_cla ADD (
        .A(A),
        .B(B),
        .sum(add_sum),
        .carry_out(add_carry)
    );

    // SUB
    eight_bit_cla_subtractor SUB (
        .A(A),
        .B(B),
        .sum(sub_diff),
        .carry_out(sub_carry)
    );

    // MUL
    wallance_tree_8_bit MUL (
        .a(A),
        .b(B),
        .product(mul_product)
    );

    // DIV
    non_restoring_division_8bit DIV (
        .QQ(A),
        .M(B),
        .quotient(div_quotient),
        .remainder(div_remainder)
    );

    // SHIFT
    eight_bit_left_shifter LSHIFT (
        .X(A),
        .S(B[2:0]),
        .Y(left_shift_out)
    );

    eight_bit_right_shifter RSHIFT (
        .X(A),
        .S(B[2:0]),
        .Y(right_shift_out)
    );

    // ALU Control
    always @(*) begin
        case (opcode)

            6'b000100: begin // ADD
                result = {7'b0, add_sum};
                carry_out = add_carry;
            end

            6'b000101: begin // SUB
                result = {7'b0, sub_diff};
                carry_out = sub_carry;
            end

            6'b000110: begin // NEG (two's complement)
                result = {8'b0, (~A + 1'b1)};
                carry_out = 0;
            end

            6'b000111: begin // MUL
                result = mul_product;
                carry_out = 0;
            end

            6'b001000: begin // DIV
                result = {div_remainder, div_quotient};
                carry_out = 0;
            end

            6'b001001: begin // OR
                result = {8'b0, (A | B)};
                carry_out = 0;
            end

            6'b001010: begin // XOR
                result = {8'b0, (A ^ B)};
                carry_out = 0;
            end

            6'b001011: begin // NAND
                result = {8'b0, ~(A & B)};
                carry_out = 0;
            end

            6'b001100: begin // NOR
                result = {8'b0, ~(A | B)};
                carry_out = 0;
            end

            6'b001101: begin // XNOR
                result = {8'b0, ~(A ^ B)};
                carry_out = 0;
            end

            6'b001110: begin // NOT
                result = {8'b0, ~A};
                carry_out = 0;
            end

            6'b001111: begin // LSHIFT
                result = {8'b0, left_shift_out};
                carry_out = 0;
            end

            6'b010000: begin // RSHIFT
                result = {8'b0, right_shift_out};
                carry_out = 0;
            end

            default: begin
                result = 16'b0;
                carry_out = 0;
            end

        endcase
    end

endmodule