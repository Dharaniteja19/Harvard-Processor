`timescale 1ns/1ps
`include "non_restoring_division_8bit.v"

module tb_non_restoring_division;
    reg [7:0] a, b;
    wire [15:0] actual;
    integer i, errors;

    non_restoring_division_8bit dut (.QQ(a), .M(b), .quotient(actual[7:0]), .remainder(actual[15:8]));

    function automatic [15:0] reference(input [7:0] x, y);
        reference = y ? {x % y, x / y} : {x, 8'hff};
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
        $display("PASS: tb_non_restoring_division (65536 vectors)");
        $finish;
    end
endmodule
