`timescale 1ns/1ps
`include "ALU.v"

module alu_8bit_tb;
    reg [7:0] a, b;
    wire [16:0] actual;
    integer i, errors;
    reg [5:0] op;
    integer code;

    alu_8bit dut (.A(a), .B(b), .opcode(op), .result(actual[15:0]), .carry_out(actual[16]));

    function automatic [16:0] reference(input [7:0] x, y, input [5:0] opcode);
        reg [8:0] tmp;
        case (opcode)
            4: begin tmp = x + y; reference = {tmp[8], 7'b0, tmp}; end
            5: begin tmp = x + {1'b0, ~y} + 1'b1; reference = {tmp[8], 7'b0, tmp}; end
            6: reference = {9'b0, (~x + 1'b1)};
            7: reference = x * y;
            8: reference = y ? {1'b0, x % y, x / y} : {1'b0, x, 8'hff};
            9: reference = x | y;
            10: reference = x ^ y;
            11: reference = {9'b0, ~(x & y)};
            12: reference = {9'b0, ~(x | y)};
            13: reference = {9'b0, ~(x ^ y)};
            14: reference = {9'b0, ~x};
            15: reference = {9'b0, x << y[2:0]};
            16: reference = x >> y[2:0];
            default: reference = 0;
        endcase
    endfunction

    initial #2000000 $fatal(1, "%m timeout");

    initial begin
        errors = 0;
        // Test every opcode on boundary values and a deterministic input sweep.
        for (code = 0; code < 64; code = code + 1) begin
            op = code;
            for (i = 0; i < 1024; i = i + 1) begin
                a = i[7:0];
                case (i / 256)
                    0: b = 0;
                    1: b = 1;
                    2: b = 255;
                    3: b = (i * 73 + 19) & 255;
                endcase
                #1;
                if (actual !== reference(a, b, op))
                    $fatal(1, "%m op=%0d a=%0d b=%0d got=%h expected=%h",
                           op, a, b, actual, reference(a, b, op));
            end
        end
        $display("PASS: alu_8bit_tb (65536 vectors)");
        $finish;
    end
endmodule
