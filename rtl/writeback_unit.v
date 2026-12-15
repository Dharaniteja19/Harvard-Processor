module writeback_unit(

    input  [31:0] instruction,
    input  [15:0]  alu_result,
    input  [7:0]  mem_data,
    input  [7:0]  reg_src_data,
    output [7:0] mem_src_addr,
    output reg [7:0] data_out,
    output reg [4:0] reg_addr,
    output reg [7:0] mem_addr
);

wire [5:0] opcode;
assign opcode = instruction[31:26];
assign mem_src_addr = instruction[7:0];

always @(*) begin
    mem_addr = 0;
    reg_addr = 0;
    data_out = 0;


    // 000000 : MOV Rdst, #imm
    if(opcode == 6'b000000) begin
        data_out = instruction[7:0];
        reg_addr = instruction[25:21];
        mem_addr = 8'bxxxxxxxx;
    end

    // 000001 : MOV Rdst, Rsrc
    else if(opcode == 6'b000001) begin
        data_out = reg_src_data;
        reg_addr = instruction[25:21];
        mem_addr = 8'bxxxxxxxx;
    end

    // 000010 : LOAD Rdst, [addr]
    else if(opcode == 6'b000010) begin
        data_out = mem_data;
        reg_addr = instruction[25:21];
        mem_addr = 8'bxxxxxxxx;
    end

    // 000011 : STORE [addr], Rsrc
    else if(opcode == 6'b000011) begin
        data_out = reg_src_data;
        mem_addr = instruction[25:18];
        reg_addr = 5'bxxxxx;
    end

    // 000100 : ADD
    else if(opcode == 6'b000100) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 000101 : SUB
    else if(opcode == 6'b000101) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 000110 : NEG
    else if(opcode == 6'b000110) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 000111 : MUL
    else if(opcode == 6'b000111) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[25:21];
    end

    // 001000 : DIV
    else if(opcode == 6'b001000) begin
        data_out = alu_result;
        reg_addr = instruction[20:16];
    end

    // 001001 : OR
    else if(opcode == 6'b001001) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001010 : XOR
    else if(opcode == 6'b001010) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001011 : NAND
    else if(opcode == 6'b001011) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001100 : NOR
    else if(opcode == 6'b001100) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001101 : XNOR
    else if(opcode == 6'b001101) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001110 : NOT
    else if(opcode == 6'b001110) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 001111 : LLSH
    else if(opcode == 6'b001111) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end

    // 010000 : LRSH
    else if(opcode == 6'b010000) begin
        data_out = alu_result[7:0];
        reg_addr = instruction[20:16];
    end
    else begin
        data_out = 8'b00000000;
        reg_addr = 5'bxxxxx;
        mem_addr = 8'bxxxxxxxx;
    end

end

endmodule
