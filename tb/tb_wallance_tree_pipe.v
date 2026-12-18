`timescale 1ns/1ps
`include "wallance_tree_pipe.v"

module tb_wallance_tree_pipe;
    reg [7:0] a, b;
    wire [15:0] actual;
    integer i, errors;
    localparam LATENCY = 3;
    reg clk = 0, rst = 1;
    always #5 clk = ~clk;

    wallance_tree_8_bit_pipe dut (.clk(clk), .rst(rst), .a(a), .b(b), .product(actual));

    function automatic [15:0] reference(input [7:0] x, y);
        reference = x * y;
    endfunction

    initial #2000000 $fatal(1, "%m timeout");

    initial begin
        errors = 0;
        a = 0;
        b = 0;
        repeat (2) @(negedge clk);
        if (actual !== 0) $fatal(1, "%m reset failed");
        rst = 0;
        // Launch at the falling edge and check after LATENCY rising edges.
        // Drain the pipeline so the last input is checked too.
        for (i = 0; i < 65536 + LATENCY - 1; i = i + 1) begin : vectors
            reg [7:0] x, y;
            {a, b} = i;
            @(negedge clk);
            if (i >= LATENCY - 1) begin
                {x, y} = i - LATENCY + 1;
                if (actual !== reference(x, y)) begin
                    if (errors < 4)
                        $display("%m a=%0d b=%0d got=%h expected=%h", x, y, actual, reference(x, y));
                    errors = errors + 1;
                end
            end
        end
        if (errors) $fatal(1, "%m %0d mismatches", errors);
        $display("PASS: tb_wallance_tree_pipe (65536 vectors)");
        $finish;
    end
endmodule
