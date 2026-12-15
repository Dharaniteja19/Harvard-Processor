`include "carry_select_adder.v"
module CSA(
    input [15:0] in1,
    input [15:0] in2,
    input [15:0] in3,
    output [15:0] sum,
    output [15:0]carry
);
    assign sum = in1 ^ in2 ^ in3;
    assign carry = ((in1 & in2) | (in2 & in3) | (in1 & in3)) << 1;
endmodule


module wallance_tree_8_bit_pipe (
    input clk,
    input rst,
    input [7:0] a,
    input [7:0] b,
    output reg[15:0] product
);

wire [15:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
wire [15:0] sum1, carry1;
wire [15:0] sum2, carry2;
wire [15:0] sum3, carry3;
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

CSA csa3 (.in1(sum1), .in2(carry1), .in3(sum2), .sum(sum3), .carry(carry3));

reg [15:0] carry2_reg;
reg [15:0] sum3_reg, carry3_reg;
reg [15:0] pp6_reg, pp7_reg;


always @(posedge clk or posedge rst) begin

    if (rst) begin
        sum3_reg <= 16'b0;
        carry3_reg <= 16'b0;
        pp6_reg <= 16'b0;
        pp7_reg <= 16'b0;
        carry2_reg <= 16'b0;
    end else begin
        sum3_reg <= sum3;
        carry3_reg <= carry3;
        carry2_reg <= carry2;
        pp6_reg <= pp6;
        pp7_reg <= pp7;
    end


end

wire [15:0] sum4, carry4;
wire [15:0] sum5, carry5;
wire [15:0] sum6, carry6;
reg [15:0] sum6_reg, carry6_reg;  
CSA csa4 (.in1(carry2_reg), .in2(pp6_reg), .in3(pp7_reg), .sum(sum4), .carry(carry4));

CSA csa5 (.in1(sum3_reg), .in2(carry3_reg), .in3(sum4), .sum(sum5), .carry(carry5));

CSA csa6 (.in1(sum5), .in2(carry5), .in3(carry4), .sum(sum6), .carry(carry6));


always @(posedge clk or posedge rst) begin

    if (rst) begin
        sum6_reg <= 16'b0;
        carry6_reg <= 16'b0;
    end else begin
        sum6_reg <= sum6;
        carry6_reg <= carry6;
    end
end

wire [15:0] result;

carry_select_adder final_adder (
    .A(sum6_reg),
    .B(carry6_reg),
    .cin(1'b0),
    .Sum(result),
    .Cout()
);

always @(posedge clk or posedge rst) begin
    if (rst) begin

        product <= 16'b0;
        
    end else begin
        product <= result;
    end
end



endmodule