`include "carry_select_adder.v"
module CSA(
    input [15:0] in1,
    input [15:0] in2,
    input [15:0] in3,
    output [15:0] sum,
    output [15:0] carry
);
    assign sum = in1 ^ in2 ^ in3;
    assign carry = ((in1 & in2) | (in2 & in3) | (in1 & in3)) << 1;
endmodule



module wallance_tree_8_bit (
    input [7:0] a,input [7:0] b, output [15:0] product
);
wire [15:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
wire [15:0] sum1, carry1;
wire [15:0] sum2, carry2;

assign pp0 = (a & {8{b[0]}}) << 0;
assign pp1 = (a & {8{b[1]}}) << 1;
assign pp2 = (a & {8{b[2]}}) << 2;
assign pp3 = (a & {8{b[3]}}) << 3;
assign pp4 = (a & {8{b[4]}}) << 4;
assign pp5 = (a & {8{b[5]}}) << 5;
assign pp6 = (a & {8{b[6]}}) << 6;
assign pp7 = (a & {8{b[7]}}) << 7;

CSA csa1 (.in1(pp0), .in2(pp1), .in3(pp2), .sum(sum1), .carry(carry1));

CSA csa2 (.in1(pp3), .in2(pp4), .in3(pp5), .sum(sum2), .carry(carry2));

wire [15:0] sum3, carry3;
CSA csa3 (.in1(sum1), .in2(carry1), .in3(sum2), .sum(sum3), .carry(carry3));

wire [15:0] sum4, carry4;
CSA csa4 (.in1(carry2), .in2(pp6), .in3(pp7), .sum(sum4), .carry(carry4));

wire [15:0] sum5, carry5;
CSA csa5 (.in1(sum3), .in2(carry3), .in3(sum4), .sum(sum5), .carry(carry5));

wire [15:0] sum6, carry6;
CSA csa6 (.in1(sum5), .in2(carry5), .in3(carry4), .sum(sum6), .carry(carry6));

carry_select_adder final_adder (
    .A(sum6),
    .B(carry6),
    .cin(1'b0),
    .Sum(product),
    .Cout()
);

    
endmodule