module mux_two_one (
  input sel,
  input i0, 
  input i1, 
  output y
  );
  
  assign y = (sel) ? i1 : i0;
    
endmodule

module eight_bit_left_shifter (input [7:0] X, input [2:0] S, output [7:0] Y);

  wire [7:0] W1, W2;
  
  mux_two_one M0(S[0], X[0], 1'b0, W1[0]);  
  mux_two_one M1(S[0], X[1], X[0], W1[1]);
  mux_two_one M2(S[0], X[2], X[1], W1[2]);
  mux_two_one M3(S[0], X[3], X[2], W1[3]);
  mux_two_one M4(S[0], X[4], X[3], W1[4]);
  mux_two_one M5(S[0], X[5], X[4], W1[5]);
  mux_two_one M6(S[0], X[6], X[5], W1[6]);
  mux_two_one M7(S[0], X[7], X[6], W1[7]); 


  mux_two_one M8(S[1], W1[0], 1'b0, W2[0]);
  mux_two_one M9(S[1], W1[1], 1'b0, W2[1]);
  mux_two_one M10(S[1], W1[2], W1[0], W2[2]);
  mux_two_one M11(S[1], W1[3], W1[1], W2[3]);
  mux_two_one M12(S[1], W1[4], W1[2], W2[4]);
  mux_two_one M13(S[1], W1[5], W1[3], W2[5]);
  mux_two_one M14(S[1], W1[6], W1[4], W2[6]);
  mux_two_one M15(S[1], W1[7], W1[5], W2[7]);   

  mux_two_one M16(S[2], W2[0], 1'b0, Y[0]);
  mux_two_one M17(S[2], W2[1], 1'b0, Y[1]);
  mux_two_one M18(S[2], W2[2], 1'b0, Y[2]);
  mux_two_one M19(S[2], W2[3], 1'b0, Y[3]);
  mux_two_one M20(S[2], W2[4], W2[0], Y[4]);
  mux_two_one M21(S[2], W2[5], W2[1], Y[5]);
  mux_two_one M22(S[2], W2[6], W2[2], Y[6]);
  mux_two_one M23(S[2], W2[7], W2[3], Y[7]);    

endmodule