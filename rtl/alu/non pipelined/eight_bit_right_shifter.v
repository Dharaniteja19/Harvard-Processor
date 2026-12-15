module right_mux_two_one (input sel, input i0, input i1, output y);
  assign y = (sel) ? i1 : i0;
endmodule


module eight_bit_right_shifter (
    input  [7:0] X,
    input  [2:0] S,
    output [7:0] Y
);

  wire [7:0] W1, W2;

  right_mux_two_one M0 (S[0], X[0], X[1], W1[0]);
  right_mux_two_one M1 (S[0], X[1], X[2], W1[1]);
  right_mux_two_one M2 (S[0], X[2], X[3], W1[2]);
  right_mux_two_one M3 (S[0], X[3], X[4], W1[3]);
  right_mux_two_one M4 (S[0], X[4], X[5], W1[4]);
  right_mux_two_one M5 (S[0], X[5], X[6], W1[5]);
  right_mux_two_one M6 (S[0], X[6], X[7], W1[6]);
  right_mux_two_one M7 (S[0], X[7], 1'b0, W1[7]);

  right_mux_two_one M8  (S[1], W1[0], W1[2], W2[0]);
  right_mux_two_one M9  (S[1], W1[1], W1[3], W2[1]);
  right_mux_two_one M10 (S[1], W1[2], W1[4], W2[2]);
  right_mux_two_one M11 (S[1], W1[3], W1[5], W2[3]);
  right_mux_two_one M12 (S[1], W1[4], W1[6], W2[4]);
  right_mux_two_one M13 (S[1], W1[5], W1[7], W2[5]);
  right_mux_two_one M14 (S[1], W1[6], 1'b0,  W2[6]);
  right_mux_two_one M15 (S[1], W1[7], 1'b0,  W2[7]);

  right_mux_two_one M16 (S[2], W2[0], W2[4], Y[0]);
  right_mux_two_one M17 (S[2], W2[1], W2[5], Y[1]);
  right_mux_two_one M18 (S[2], W2[2], W2[6], Y[2]);
  right_mux_two_one M19 (S[2], W2[3], W2[7], Y[3]);
  right_mux_two_one M20 (S[2], W2[4], 1'b0,  Y[4]);
  right_mux_two_one M21 (S[2], W2[5], 1'b0,  Y[5]);
  right_mux_two_one M22 (S[2], W2[6], 1'b0,  Y[6]);
  right_mux_two_one M23 (S[2], W2[7], 1'b0,  Y[7]);

endmodule