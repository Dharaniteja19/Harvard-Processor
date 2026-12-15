module mux_two_one (input sel, input i0, input i1, output y);
  assign y = (sel) ? i1 : i0;
    
endmodule

module eight_bit_right_shifter_pipelined (
  input clk, 
  input rst, 
  input [7:0] X, 
  input [2:0] S, 
  output reg [7:0] Y
  );

//Stage 1
  wire [7:0] W1;
  reg [7:0] W1_reg;
  reg [2:0] S1_reg;

  mux_two_one M0 (S[0], X[0], X[1], W1[0]);
  mux_two_one M1 (S[0], X[1], X[2], W1[1]);
  mux_two_one M2 (S[0], X[2], X[3], W1[2]);
  mux_two_one M3 (S[0], X[3], X[4], W1[3]);
  mux_two_one M4 (S[0], X[4], X[5], W1[4]);
  mux_two_one M5 (S[0], X[5], X[6], W1[5]);
  mux_two_one M6 (S[0], X[6], X[7], W1[6]);
  mux_two_one M7 (S[0], X[7], 1'b0, W1[7]);

  always @(posedge clk or posedge rst) begin
    if (rst) begin
        W1_reg <= 8'b0;
        S1_reg <= 3'b0;
    end else begin
        W1_reg <= W1;
        S1_reg <= S;
    end
  end 

  //Stage 2
    wire [7:0] W2; 
    wire [2:0] S2;
    reg [7:0] W2_reg;
    reg [2:0] S2_reg;
    assign S2 = S1_reg;

  mux_two_one M8  (S2[1], W1_reg[0], W1_reg[2], W2[0]);
  mux_two_one M9  (S2[1], W1_reg[1], W1_reg[3], W2[1]);
  mux_two_one M10 (S2[1], W1_reg[2], W1_reg[4], W2[2]);
  mux_two_one M11 (S2[1], W1_reg[3], W1_reg[5], W2[3]);
  mux_two_one M12 (S2[1], W1_reg[4], W1_reg[6], W2[4]);
  mux_two_one M13 (S2[1], W1_reg[5], W1_reg[7], W2[5]);
  mux_two_one M14 (S2[1], W1_reg[6], 1'b0,  W2[6]);
  mux_two_one M15 (S2[1], W1_reg[7], 1'b0,  W2[7]);

    

   always @(posedge clk or posedge rst) begin
     if (rst) begin
        W2_reg <= 8'b0;
        S2_reg <= 3'b0;
     end else begin
        W2_reg <= W2;
        S2_reg <= S2;
     end
   end
  
  //Stage 3
  wire [7:0] W3;
  wire [2:0] S3;
  assign S3 = S2_reg;
  mux_two_one M16 (S3[2], W2_reg[0], W2_reg[4], W3[0]);
  mux_two_one M17 (S3[2], W2_reg[1], W2_reg[5], W3[1]);
  mux_two_one M18 (S3[2], W2_reg[2], W2_reg[6], W3[2]);
  mux_two_one M19 (S3[2], W2_reg[3], W2_reg[7], W3[3]);
  mux_two_one M20 (S3[2], W2_reg[4], 1'b0,  W3[4]);
  mux_two_one M21 (S3[2], W2_reg[5], 1'b0,  W3[5]);
  mux_two_one M22 (S3[2], W2_reg[6], 1'b0,  W3[6]);
  mux_two_one M23 (S3[2], W2_reg[7], 1'b0,  W3[7]);

  always @(posedge clk or posedge rst) begin
    if (rst) begin
        Y <= 8'b0;
    end else begin
        Y <= W3;
    end
  end

  endmodule