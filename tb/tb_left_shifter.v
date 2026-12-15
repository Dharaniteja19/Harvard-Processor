`include "eight_bit_left_shifter.v"

module tb_eight_bit_log_shifter;

  reg  [7:0] X;
  reg  [2:0] S;
  wire [7:0] Y;

  eight_bit_left_shifter DUT (
    .X(X),
    .S(S),
    .Y(Y)
  );

  initial begin

    $dumpfile("eight_bit_log_shifter.vcd");
    $dumpvars(0, tb_eight_bit_log_shifter);

    $display("Time\tS\tX\t\tY");
    $display("-----------------------------------");
    $monitor("%0t\t%b\t%b\t%b", $time, S, X, Y);

 
    X = 8'b10110011; S = 3'b000; #10;
    S = 3'b001; #10; 
    S = 3'b010; #10;
    S = 3'b011; #10; 
    S = 3'b100; #10; 

    X = 8'b11110000; S = 3'b001; #10;
    S = 3'b010; #10;
    S = 3'b011; #10;

    $finish;
  end

endmodule