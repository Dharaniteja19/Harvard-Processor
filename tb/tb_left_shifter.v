`timescale 1ns/1ps
`include "eight_bit_left_shifter.v"

module tb_eight_bit_log_shifter;
    reg [7:0] a, b;
    wire [7:0] actual;
    integer i, errors;

    eight_bit_left_shifter dut (.X(a), .S(b[2:0]), .Y(actual));

    function automatic [7:0] reference(input [7:0] x, y);
        reference = x << y[2:0];
    endfunction

    initial #2000000 $fatal(1, "%m timeout");

    initial begin
        errors = 0;
        for (i = 0; i < 2048; i = i + 1) begin : vectors
            reg [7:0] x, y;
            {a, b[2:0]} = i;
            #1;
            {x, y[2:0]} = i;
            if (actual !== reference(x, y)) begin
                if (errors < 4)
                    $display("%m a=%0d b=%0d got=%h expected=%h", x, y[2:0], actual, reference(x, y));
                errors = errors + 1;
            end
        end
        if (errors) $fatal(1, "%m %0d mismatches", errors);
        $display("PASS: tb_eight_bit_log_shifter (2048 vectors)");
        $finish;
    end
endmodule
