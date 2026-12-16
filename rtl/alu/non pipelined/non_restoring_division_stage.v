module non_restoring_division_stage (
    input wire [8:0] A_in,
    input wire [7:0] Q_in, M,
    output wire [8:0] A_out,
    output wire [7:0] Q_out
);
    // The extra sign bit keeps divisors 128 through 255 representable.
    wire [8:0] shifted = {A_in[7:0], Q_in[7]};
    wire [8:0] divisor = {1'b0, M};
    assign A_out = A_in[8] ? shifted + divisor : shifted - divisor;
    assign Q_out = {Q_in[6:0], ~A_out[8]};
endmodule
