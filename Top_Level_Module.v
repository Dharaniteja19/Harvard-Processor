`include "Fetch_unit.v"
`include "register_file.v"
`include "decode_unit.v"
`include "ALU.v"
`include "data_memory.v"
`include "writeback_unit.v"

module top_level_processor (
    input clk,
    input reset,

    input [31:0] instr_in,
    input instr_write_en
);
    // PROGRAM COUNTER (PC)
    reg [5:0] pc;

    always @(posedge clk or posedge reset) begin
        if (reset)
            pc <= 6'd0;
        else if (!instr_write_en)   
            pc <= pc + 1'b1;
    end

    // Instruction wire
    wire [31:0] instruction;

    // FETCH UNIT
    fetch_unit fetch (
        .clk(clk),
        .reset(reset),
        .instr_in(instr_in),
        .write_enable(instr_write_en),
        .read_addr(pc),
        .instr_out(instruction)
    );

    wire [5:0] opcode;
    assign opcode = instruction[31:26];

 
    // REGISTER FILE
    wire [4:0] reg_addr_A, reg_addr_B;
    wire [7:0] reg_data_A, reg_data_B;

    wire [4:0] reg_write_addr;
    wire [7:0] reg_write_data;
    wire reg_write_en;

    register_file regfile (
        .clk(clk),
        .write_en(reg_write_en),
        .read_addr_A(reg_addr_A),
        .read_addr_B(reg_addr_B),
        .write_addr(reg_write_addr),
        .data_in(reg_write_data),
        .data_out_A(reg_data_A),
        .data_out_B(reg_data_B)
    );

    // DECODE
    wire [7:0] A, B;

    decode_unit decode (
        .instruction(instruction),
        .reg_data_A(reg_data_A),
        .reg_data_B(reg_data_B),
        .reg_address_A(reg_addr_A),
        .reg_address_B(reg_addr_B),
        .A(A),
        .B(B)
    );

    // ALU
    wire [15:0] alu_result;
    wire carry_out;

    alu_8bit alu (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(alu_result),
        .carry_out(carry_out)
    );

    // DATA MEMORY
    wire [7:0] mem_addr;
    wire [7:0] mem_src_addr;
    wire [7:0] mem_data_out;
    wire mem_write_en;

    data_memory dmem (
        .clk(clk),
        .write_en(mem_write_en),
        .read_addr(mem_src_addr),
        .write_addr(mem_addr),
        .data_in(reg_write_data),
        .data_out(mem_data_out)
    );

    // WRITEBACK
    writeback_unit wb (
        .instruction(instruction),
        .alu_result(alu_result),
        .mem_data(mem_data_out),
        .reg_src_data(A),

        .mem_src_addr(mem_src_addr),

        .data_out(reg_write_data),
        .reg_addr(reg_write_addr),
        .mem_addr(mem_addr)
    );

    // CONTROL LOGIC
    assign mem_write_en = !reset && !instr_write_en && (opcode == 6'b000011); // STORE
    assign reg_write_en = !reset && !instr_write_en && (opcode <= 6'd16) && (opcode != 6'd3);

endmodule