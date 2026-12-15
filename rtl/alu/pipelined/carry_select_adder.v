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

    eight_bit_cla lower (
        .A(A[7:0]), 
        .B(B[7:0]),
        .cin(cin), 
        .sum(sum_lower), 
        .carry_out(c_out_lower) 
    );

    eight_bit_cla upper0 (
        .A(A[15:8]), 
        .B(B[15:8]),
        .cin(1'b0), 
        .sum(sum_upper_0), 
        .carry_out(c_out_upper_0)
    );

    eight_bit_cla upper1 (
        .A(A[15:8]), 
        .B(B[15:8]), 
        .cin(1'b1), 
        .sum(sum_upper_1), 
        .carry_out(c_out_upper_1)
    );
    
    assign Sum[7:0]  = sum_lower;
    assign Sum[15:8] = (c_out_lower) ? sum_upper_1 : sum_upper_0;
    assign Cout      = (c_out_lower) ? c_out_upper_1 : c_out_upper_0;

endmodule