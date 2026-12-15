`include "cla.v"

module carry_select_adder(
    input [15:0] A,
    input [15:0] B,
    input cin,       
    output [15:0] Sum,
    output Cout
);

    wire [7:0] sum_lower;
    wire c_out_lower;
    
    wire [7:0] sum_upper_0, sum_upper_1;
    wire c_out_upper_0, c_out_upper_1;

    assign {c_out_lower, sum_lower} = {1'b0,A[7:0]} + B[7:0] + cin;
    assign {c_out_upper_0, sum_upper_0} = {1'b0,A[15:8]} + B[15:8];
    assign {c_out_upper_1, sum_upper_1} = {1'b0,A[15:8]} + B[15:8] + 1'b1;

    assign Sum[7:0]  = sum_lower;
    assign Sum[15:8] = (c_out_lower) ? sum_upper_1 : sum_upper_0;
    assign Cout      = (c_out_lower) ? c_out_upper_1 : c_out_upper_0;

endmodule