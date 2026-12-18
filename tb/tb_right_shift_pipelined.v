`timescale 1ns/1ps
`include "eight_bit_right_shifter_pipelined.v"

module tb_eight_bit_right_shifter_pipelined;
    reg [7:0] a, b;
    wire [7:0] actual;
    integer i, errors;
    localparam LATENCY = 3;
    reg clk = 0, rst = 1;
    always #5 clk = ~clk;

    eight_bit_right_shifter_pipelined dut (.clk(clk), .rst(rst), .X(a), .S(b[2:0]), .Y(actual));

    function automatic [7:0] reference(input [7:0] x, y);
        reference = x >> y[2:0];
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
        for (i = 0; i < 2048 + LATENCY - 1; i = i + 1) begin : vectors
            reg [7:0] x, y;
            {a, b[2:0]} = i;
            @(negedge clk);
            if (i >= LATENCY - 1) begin
                {x, y[2:0]} = i - LATENCY + 1;
                if (actual !== reference(x, y)) begin
                    if (errors < 4)
                        $display("%m a=%0d b=%0d got=%h expected=%h", x, y[2:0], actual, reference(x, y));
                    errors = errors + 1;
                end
            end
        end
        if (errors) $fatal(1, "%m %0d mismatches", errors);
        $display("PASS: tb_eight_bit_right_shifter_pipelined (2048 vectors)");
        $finish;
    end
endmodule
