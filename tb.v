`timescale 1ns/1ps

module tb_top;

    reg clk;
    reg reset;

    reg [31:0] instr_in;
    reg instr_write_en;

    top_level_processor dut (
        .clk(clk),
        .reset(reset),
        .instr_in(instr_in),
        .instr_write_en(instr_write_en)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        instr_write_en = 0;
        instr_in = 0;

        @(negedge clk);
        reset = 0;

        // LOAD PROGRAM

        instr_write_en = 1;

        // MOV R1, #5
        instr_in = {6'b000000, 5'd1, 13'd0, 8'd5};
        @(negedge clk);

        // MOV R2, #7
        instr_in = {6'b000000, 5'd2, 13'd0, 8'd7};
        @(negedge clk);

        // MOV R3, #5
        instr_in = {6'b000000, 5'd3, 13'd0, 8'd5};
        @(negedge clk);

        // MOV R4, #7
        instr_in = {6'b000000, 5'd4, 13'd0, 8'd7};
        @(negedge clk);

        // MOV R5, #5
        instr_in = {6'b000000, 5'd5, 13'd0, 8'd5};
        @(negedge clk);

        // MOV R6, #7
        instr_in = {6'b000000, 5'd6, 13'd0, 8'd7};
        @(negedge clk);

        // ADD R7 = R3 + R1
        instr_in = {6'b000100, 5'd0, 5'd7, 6'd0, 5'd3, 5'd1};
        @(negedge clk);
        // ADD R7 = R7 + R5
        instr_in = {6'b000100, 5'd0, 5'd7, 6'd0, 5'd7, 5'd5};
        @(negedge clk);
        // ADD R8 = R2 + R4
        instr_in = {6'b000100, 5'd0, 5'd8, 6'd0, 5'd2, 5'd4};
        @(negedge clk);
        // ADD R8 = R8 + R6
        instr_in = {6'b000100, 5'd0, 5'd8, 6'd0, 5'd8, 5'd6};
        @(negedge clk);
        instr_in = {6'b000001, 5'd9, 16'd0, 5'd7}; 
        @(negedge clk);
        //DIV R9 = R8 / R7
        instr_in = {6'b001000, 5'd0, 5'd9, 6'd0, 5'd8, 5'd7};
        @(negedge clk);

        instr_in = {6'b000011, 8'd0, 13'd0, 5'd8};
        @(negedge clk);

        instr_in = {6'b000010, 5'd12, 13'd0, 8'd0};
        @(negedge clk);




        instr_write_en = 0;
        repeat (14) @(posedge clk); @(negedge clk);
        $display("R7=%0d R8=%0d R9=%0d D0=%0d R12=%0d", dut.regfile.regfile[7],dut.regfile.regfile[8],dut.regfile.regfile[9],dut.dmem.memory[0],dut.regfile.regfile[12]);
        if (dut.regfile.regfile[7] !== 8'd15 || dut.regfile.regfile[8] !== 8'd21 ||
            dut.regfile.regfile[9] !== 8'd1 || dut.dmem.memory[0] !== 8'd21 ||
            dut.regfile.regfile[12] !== 8'd21) $fatal(1, "Program mismatch");
        $display("PASS");
        $finish;
    end
endmodule

