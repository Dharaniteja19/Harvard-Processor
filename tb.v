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
    reg running = 1;
    always #5 if (running) clk = ~clk;

    // Inputs change on falling edges so the DUT samples stable instructions.
    task load;
        input [31:0] word;
        begin
            instr_in = word;
            @(negedge clk);
        end
    endtask

    task check_reg;
        input [4:0] addr;
        input [7:0] expected;
        begin
            if (dut.regfile.regfile[addr] !== expected)
                $fatal(1, "R%0d expected %0d, got %0d", addr, expected, dut.regfile.regfile[addr]);
        end
    endtask

    always @(posedge clk)
        if ((reset || instr_write_en) &&
            (dut.reg_write_en !== 1'b0 || dut.mem_write_en !== 1'b0))
            $fatal(1, "Unexpected write during reset or instruction loading");

    wire arithmetic_done;
    arithmetic_checks checks(arithmetic_done);

    initial begin
        #100000;
        $fatal(1, "Simulation timed out");
    end

    initial begin
        clk = 0;
        reset = 1;
        instr_write_en = 0;
        instr_in = 0;
        @(negedge clk);
        reset = 0;
        instr_write_en = 1;

        // Original 14-word program.
        load({6'b000000, 5'd1, 13'd0, 8'd5});  // R1 = 5
        load({6'b000000, 5'd2, 13'd0, 8'd7});  // R2 = 7
        load({6'b000000, 5'd3, 13'd0, 8'd5});  // R3 = 5
        load({6'b000000, 5'd4, 13'd0, 8'd7});  // R4 = 7
        load({6'b000000, 5'd5, 13'd0, 8'd5});  // R5 = 5
        load({6'b000000, 5'd6, 13'd0, 8'd7});  // R6 = 7
        load({6'b000100, 5'd0, 5'd7, 6'd0, 5'd3, 5'd1});  // R7 = R3 + R1
        load({6'b000100, 5'd0, 5'd7, 6'd0, 5'd7, 5'd5});  // R7 += R5
        load({6'b000100, 5'd0, 5'd8, 6'd0, 5'd2, 5'd4});  // R8 = R2 + R4
        load({6'b000100, 5'd0, 5'd8, 6'd0, 5'd8, 5'd6});  // R8 += R6
        load({6'b000001, 5'd9, 16'd0, 5'd7});  // R9 = R7
        load({6'b001000, 5'd0, 5'd9, 6'd0, 5'd8, 5'd7});  // R9 = R8 / R7
        load({6'b000011, 8'd0, 13'd0, 5'd8});  // D0 = R8
        load({6'b000010, 5'd12, 13'd0, 8'd0});  // R12 = D0

        // Use unequal operands to expose reversed source fields.
        load({6'd0, 5'd1, 13'd0, 8'd253});
        load({6'd0, 5'd2, 13'd0, 8'd3});
        load({6'd4, 5'd0, 5'd13, 6'd0, 5'd1, 5'd2});  // ADD
        load({6'd5, 5'd0, 5'd14, 6'd0, 5'd1, 5'd2});  // SUB
        load({6'd6, 5'd0, 5'd15, 6'd0, 5'd1, 5'd2});  // NEG
        load({6'd7, 5'd16, 5'd0, 6'd0, 5'd1, 5'd2});  // MUL
        load({6'd8, 5'd0, 5'd17, 6'd0, 5'd1, 5'd2});  // DIV
        load({6'd9, 5'd0, 5'd18, 6'd0, 5'd1, 5'd2});  // OR
        load({6'd10, 5'd0, 5'd19, 6'd0, 5'd1, 5'd2});  // XOR
        load({6'd11, 5'd0, 5'd20, 6'd0, 5'd1, 5'd2});  // NAND
        load({6'd12, 5'd0, 5'd21, 6'd0, 5'd1, 5'd2});  // NOR
        load({6'd13, 5'd0, 5'd22, 6'd0, 5'd1, 5'd2});  // XNOR
        load({6'd14, 5'd0, 5'd23, 6'd0, 5'd1, 5'd2});  // NOT
        load({6'd15, 5'd0, 5'd24, 6'd0, 5'd1, 5'd2});  // LSL
        load({6'd16, 5'd0, 5'd25, 6'd0, 5'd1, 5'd2});  // LSR

        load({6'd3, 8'd255, 13'd0, 5'd1});
        load({6'd2, 5'd26, 13'd0, 8'd255});
        load({6'd63, 5'd1, 5'd2, 16'd0});  // Reserved opcode

        instr_write_en = 0;
        repeat (11) @(negedge clk);
        check_reg(9, 15);  // MOV before DIV overwrites R9
        repeat (3) @(negedge clk);
        check_reg(7, 15);
        check_reg(8, 21);
        check_reg(9, 1);
        check_reg(12, 21);
        if (dut.dmem.memory[0] !== 8'd21) $fatal(1, "STORE at address zero failed");
        $display("R7=15 R8=21 R9=1 D0=21 R12=21");

        repeat (18) @(negedge clk);
        check_reg(1, 253);
        check_reg(2, 3);
        check_reg(13, 0);
        check_reg(14, 250);
        check_reg(15, 253);
        check_reg(16, 247);
        check_reg(17, 84);
        check_reg(18, 255);
        check_reg(19, 254);
        check_reg(20, 254);
        check_reg(21, 0);
        check_reg(22, 1);
        check_reg(23, 252);
        check_reg(24, 232);
        check_reg(25, 31);
        check_reg(26, 253);

        if (dut.dmem.memory[255] !== 8'd253) $fatal(1, "STORE at address 255 failed");
        $display("PASS: 32 instructions, 17 defined opcodes and one reserved opcode");
        running = 0;
        wait (arithmetic_done);
        $finish;
    end
endmodule

module arithmetic_checks(output reg done);
    reg [7:0] x, y;
    wire [8:0] difference;
    wire carry;
    wire [7:0] q, r;
    wire [15:0] product;
    integer i, j;
    eight_bit_cla_subtractor sub(x, y, difference, carry);
    non_restoring_division_8bit div_unit(x, y, q, r);
    wallance_tree_8_bit mul(.a(x), .b(y), .product(product));

    initial begin
        done = 0;
        for (i = 0; i < 256; i = i + 1)
            for (j = 0; j < 256; j = j + 1) begin
                x = i;
                y = j;
                #1;
                if (difference[7:0] !== ((i-j) & 255) || carry !== (i >= j))
                    $fatal(1, "SUB %0d %0d", i, j);
                if (product !== i*j)
                    $fatal(1, "MUL %0d %0d got %0d", i, j, product);
                if (q !== (j ? i/j : 255) || r !== (j ? i%j : i))
                    $fatal(1, "DIV %0d %0d", i, j);
            end
        $display("PASS: 65536 operand pairs for SUB, MUL and DIV");
        done = 1;
    end
endmodule
