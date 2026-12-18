`timescale 1ns/1ps
`include "wallance_tree.v"

module wallace_tree_tb;
    reg [7:0] a, b;
    wire [15:0] actual;
    integer i, errors;

    wallance_tree_8_bit dut (.a(a), .b(b), .product(actual));

    function automatic [15:0] reference(input [7:0] x, y);
        reference = x * y;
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
        $display("PASS: wallace_tree_tb (65536 vectors)");
        $finish;
    end
endmodule
