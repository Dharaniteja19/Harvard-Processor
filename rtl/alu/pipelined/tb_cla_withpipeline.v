`include "cla_withpipeline.v"
`timescale 1ns/1ps

module tb_eight_bit_cla_simple;

    reg clk;
    reg rst;
    reg [7:0] A;
    reg [7:0] B;

    wire [8:0] sum;
    wire carry_out;

    eight_bit_cla dut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .sum(sum),
        .carry_out(carry_out)
    );

    
    always #5 clk = ~clk;


    initial begin
        
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;

        #10;
        rst = 0;

        // -------- Test 1 --------
        // 5 + 3 = 8
        @(negedge clk);
        A = 8'd61;
        B = 8'd181;

        // -------- Test 2 --------
        // 15 + 1 = 16
        @(negedge clk);
        A = 8'd15;
        B = 8'd1;

        // -------- Test 3 --------
        // 255 + 1 = 256
        @(negedge clk);
        A = 8'd255;
        B = 8'd1;

        
        repeat (10) @(posedge clk);

        $finish;
    end

    initial begin

        $dumpfile("cla_withpipeline.vcd");
        $dumpvars(0, tb_eight_bit_cla_simple);
        $monitor("time",$time, " SUM=%d | CARRY=%b",
                  sum, carry_out);
    end

endmodule
