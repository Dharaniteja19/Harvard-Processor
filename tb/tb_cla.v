`timescale 1ns/1ps
`include "cla.v"

module tb_eight_bit_cla;
    reg [7:0] a, b;
    wire [9:0] actual;
    integer i, errors;

    eight_bit_cla dut (.A(a), .B(b), .sum(actual[8:0]), .carry_out(actual[9]));

    function automatic [9:0] reference(input [7:0] x, y);
        reg [8:0] sum;
        begin
            sum = x + y;
            reference = {sum[8], sum};
        end
    endfunction

    initial #2000000 $fatal(1, "%m timeout");

    initial begin
        errors = 0;
        for (i = 0; i < 65536; i = i + 1) begin : vectors
            reg [7:0] x, y;
            {a, b} = i;
            #1;
            {x, y} = i;
            if (actual !== reference(x, y)) begin
                if (errors < 4)
                    $display("%m a=%0d b=%0d got=%h expected=%h", x, y, actual, reference(x, y));
                errors = errors + 1;
            end
        end
        if (errors) $fatal(1, "%m %0d mismatches", errors);
        $display("PASS: tb_eight_bit_cla (65536 vectors)");
        $finish;
    end
endmodule
