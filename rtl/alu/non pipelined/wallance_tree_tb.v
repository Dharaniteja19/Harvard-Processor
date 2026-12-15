
`include "wallance_tree.v"
module wallace_tree_tb;
    reg [7:0] A;
    reg [7:0] B;
    wire [15:0] Product;
    wire [15:0] Expected;
    wallance_tree_8_bit uut (
        .a(A), 
        .b(B), 
        .product(Product)
    );

    assign Expected = A * B;

    integer i;
    integer errors = 0;

    initial begin
        $dumpfile("wallace_tree.vcd");
        $dumpvars(0, wallace_tree_tb);

        $display("-------------------------------------------");
        $display("Starting Wallace Tree Multiplier Test...");
    

   
        A = 0; B = 0; #10; check();
  
        A = 255; B = 255; #10; check(); 

        A = 1; B = 255; #10; check();

        A = 255; B = 1; #10; check();
   
        A = 128; B = 128; #10; check();
    

        for (i = 0; i < 100; i = i + 1) begin
            A = $random;
            B = $random;
            #10;
            check();
            $display("A = %d, B = %d, Product = %d", A, B, Product);
        end
        

        $display("-------------------------------------------");
        if (errors == 0) begin
            $display("SUCCESS: All tests passed! (105 vectors checked)");
        end else begin
            $display("FAILURE: Found %0d mismatches.", errors);
        end
        $display("-------------------------------------------");
        $finish;
    end

endmodule