`include "non_restoring_division_8bit_pipeline.v"


module tb_non_restoring_division_simple;

    reg clk;
    reg rst;
    reg [7:0] QQ;
    reg [7:0] M;

    wire [7:0] quotient;
    wire [7:0] remainder;
           
    non_restoring_division_8bit dut (
        .clk(clk),
        .rst(rst),
        .QQ(QQ),
        .M(M),
        .quotient(quotient),
        .remainder(remainder)
    );
      integer cycle_count = 0;
    // Clock (10ns period)
    always #5 clk = ~clk;

    always @(posedge clk) begin
    if (rst)
        cycle_count <= 0;
    else
        cycle_count <= cycle_count + 1;

    // Divider pipeline latency = 8 clocks
    if (cycle_count >= 8) begin
        $display("Time=%0t | FINAL Output -> Q=%d R=%d",
                 $time, quotient, remainder);
    end
end

    initial begin
        clk = 0;
        rst = 1;
        QQ = 0;
        M = 1;

        #10;
        rst = 0;

        // -------- Test 1 --------
        // 20 / 3 = 6 R2
        @(negedge clk);
        QQ = 8'd20;
        M  = 8'd3;

        // -------- Test 2 --------
        // 255 / 5 = 51 R0
        @(negedge clk);
        QQ = 8'd255;
        M  = 8'd5;

        // -------- Test 3 --------
        // 100 / 7 = 14 R2
        @(negedge clk);
        QQ = 8'd100;
        M  = 8'd7;

        // -------- Test 4 --------
        // 50 / 9 = 5 R5
        @(negedge clk);
        QQ = 8'd50;
        M  = 8'd9;


        // -------- Test 5 --------
        // 50 / 9 = 5 R5
        @(negedge clk);
        QQ = 8'd127;
        M  = 8'd128;        
        // -------- Test 6 --------
        // 50 / 9 = 5 R5
        @(negedge clk);
        QQ = 8'd127;
        M  = 8'd128;   

        // -------- Test 7 --------
        // 50 / 9 = 5 R5
        @(negedge clk);
        QQ = 8'd127;
        M  = 8'd127;   

         // -------- Test 8 --------
        // Wait to observe pipeline outputs
        repeat (9) @(posedge clk);

        $finish;
    end

  

    // Waveform dump
    initial begin
        $dumpfile("division_pipeline.vcd");
        $dumpvars(0, tb_non_restoring_division_simple);
    end

endmodule
