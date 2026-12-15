`timescale 1ns/1ps

module alu_8bit_tb;

    reg [7:0] A;
    reg [7:0] B;
    reg [5:0] opcode;

    wire [15:0] result;
    wire carry_out;

    alu_8bit uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry_out(carry_out)
    );

    task display;
        begin
            $display("Time=%0t | opcode=%b | A=%d | B=%d | result=%d | carry=%b",
                      $time, opcode, A, B, result, carry_out);
        end
    endtask

    initial begin

        $display("===== ALU TEST START =====");

        // -------- ADD --------
        opcode = 6'b000100; A = 8'd10; B = 8'd5; #10; display();

        // -------- SUB --------
        opcode = 6'b000101; A = 8'd10; B = 8'd3; #10; display();

        // -------- NEG --------
        opcode = 6'b000110; A = 8'd5; B = 0; #10; display();

        // -------- MUL --------
        opcode = 6'b000111; A = 8'd4; B = 8'd3; #10; display();

        // -------- DIV --------
        opcode = 6'b001000; A = 8'd20; B = 8'd4; #10; display();

        // -------- OR --------
        opcode = 6'b001001; A = 8'b10101010; B = 8'b11001100; #10; display();

        // -------- XOR --------
        opcode = 6'b001010; A = 8'b10101010; B = 8'b11001100; #10; display();

        // -------- NAND --------
        opcode = 6'b001011; A = 8'b10101010; B = 8'b11001100; #10; display();

        // -------- NOR --------
        opcode = 6'b001100; A = 8'b10101010; B = 8'b11001100; #10; display();

        // -------- XNOR --------
        opcode = 6'b001101; A = 8'b10101010; B = 8'b11001100; #10; display();

        // -------- NOT --------
        opcode = 6'b001110; A = 8'b10101010; B = 0; #10; display();

        // -------- LEFT SHIFT --------
        opcode = 6'b001111; A = 8'd3; B = 8'd2; #10; display();

        // -------- RIGHT SHIFT --------
        opcode = 6'b010000; A = 8'd16; B = 8'd2; #10; display();

        // -------- EDGE CASES --------

        // Overflow ADD
        opcode = 6'b000100; A = 8'd255; B = 8'd1; #10; display();

        // Division by zero (observe behavior)
        opcode = 6'b001000; A = 8'd10; B = 8'd0; #10; display();

        // Negative result SUB
        opcode = 6'b000101; A = 8'd5; B = 8'd10; #10; display();

        $display("===== ALU TEST END =====");
        $stop;

    end

endmodule