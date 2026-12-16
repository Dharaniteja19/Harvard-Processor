`include "non_restoring_division_stage.v"
module non_restoring_division_8bit (
    input wire [7:0] QQ, M,
    output wire [7:0] quotient, remainder
);
    wire [8:0] partial [0:8];
    wire [7:0] bits_q [0:8];
    assign partial[0] = 9'd0;
    assign bits_q[0] = QQ;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : stages
            non_restoring_division_stage step (
                .A_in(partial[i]), .Q_in(bits_q[i]), .M(M),
                .A_out(partial[i+1]), .Q_out(bits_q[i+1])
            );
        end
    endgenerate

    wire [8:0] restored = partial[8][8] ? partial[8] + {1'b0, M} : partial[8];
    assign quotient = (M == 0) ? 8'hff : bits_q[8];
    assign remainder = (M == 0) ? QQ : restored[7:0];
endmodule
