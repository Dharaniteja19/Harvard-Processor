module decode_unit(
    input [31:0] instruction,
    input [7:0] reg_data_A,
    input [7:0] reg_data_B,

    output [4:0] reg_address_A,
    output [4:0] reg_address_B,

    output reg [7:0] A,
    output reg [7:0] B
);

wire [5:0] opcode;

assign opcode = instruction[31:26];
assign reg_address_A = instruction[9:5];   // rsrc2
assign reg_address_B = instruction[4:0];   // rsrc1

always @(*)
begin

    if(opcode == 6'b000000)       // MOV Rdst, #imm
    begin
        A = 8'd0;
        B = 8'd0;
    end
    else if(opcode == 6'b000001)  // MOV Rdst, Rsrc
    begin
        A = reg_data_B;  // rsrc1
        B = 8'd0;
    end
    else if(opcode == 6'b000011)
    begin
        A = reg_data_B;
        B = 8'b0;
    end

    else if(opcode == 6'b000100)       // ADD
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b000101)  // SUB
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b000110)  // NEG
    begin
        A = reg_data_B;
        B = 8'd0;
    end

    else if(opcode == 6'b000111)  // MUL
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001000)  // DIV
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001001)  // OR
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001010)  // XOR
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001011)  // NAND
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001100)  // NOR
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001101)  // XNOR
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b001110)  // NOT
    begin
        A = reg_data_B;
        B = 8'd0;
    end

    else if(opcode == 6'b001111)  // LSH
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else if(opcode == 6'b010000)  // RSH
    begin
        A = reg_data_A;
        B = reg_data_B;
    end

    else
    begin
        A = 8'd0;
        B = 8'd0;
    end

end

endmodule