`include "wallance_tree_pipe.v"
`timescale 1ns/1ps

module tb_wallance_tree_pipe;

    reg clk;
    reg rst;
    reg [7:0] A;
    reg [7:0] B;
    wire [15:0] product;

    wallance_tree_8_bit_pipe dut (
        .clk(clk),
        .rst(rst),
        .a(A),
        .b(B),
        .product(product)
    );
    always #5 clk = ~clk;


    initial begin
        
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;

        #10;
        rst = 0;

        @(negedge clk);
        A = 8'd255;
        B = 8'd255;

        @(negedge clk);
        A = 8'd225;
        B = 8'd225;

        @(negedge clk);
        A = 8'd255;
        B = 8'd69;

        @(negedge clk);
        A = 8'd128;
        B = 8'd128;

        @(negedge clk);
        A = 8'd100;
        B = 8'd100;

        
        repeat (10) @(posedge clk);

        $finish;
    end

    initial begin

        $dumpfile("tb_wallance_tree_pipe.vcd");
        $dumpvars(0, tb_wallance_tree_pipe);
        $monitor("time",$time, " PRODUCT=%d",
                  product);
    end

endmodule
