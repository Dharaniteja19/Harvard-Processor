`timescale 1ns/1ps
`include "sub_cla.v"
module tb_eight_bit_cla;

    reg  [7:0] A;
    reg  [7:0] B;
    wire [8:0] sum;
    wire       carry_out;

    reg  [8:0] expected;

    eight_bit_cla DUT (
        .A(A),
        .B(B),
        .sum(sum),
        .carry_out(carry_out)
    );

    // integer i;

    initial begin
            // $dumpfile("cla.vcd");
            // $dumpvars(0, tb_eight_bit_cla);
            // $display("Time   A       B       | SUM     COUT | EXPECTED");
            // $display("--------------------------------------------------");

            // for (i = 0; i <10; i = i + 1) begin
            //     A = $random;
            //     B = $random;
            //     #1;

            //     expected = A + B;

            //     if ({sum} !== expected) begin
            //         $display("FAIL   %d   %d   | %d   %d | %d|| %b",
            //                  A, B, sum, carry_out, expected, expected[8]);
            //     end
            //     else begin
            //         $display("PASS   %d   %d   | %d   %d | %d|| %b",
            //                  A, B, sum, carry_out, expected, expected[8]);
            //     end
        //end

        B = 8'd10; A = 8'd5; #10;
        $display("A=%b, B=%b, SUM=%b, CARRY_OUT=%d", A, B, sum[7:0], carry_out);
        if(sum[7] == 1'b1)begin
            $display("sum=%d", ~sum[7:0] );

        end
    end

endmodule
