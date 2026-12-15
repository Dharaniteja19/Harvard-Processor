module register_file(
    input clk,
    input write_en,
    input [4:0] read_addr_A,
    input [4:0] read_addr_B,
    input [4:0] write_addr,
    input [7:0] data_in,

    output [7:0] data_out_A,
    output [7:0] data_out_B
);

reg [7:0] regfile [31:0];

assign data_out_A = regfile[read_addr_A];
assign data_out_B = regfile[read_addr_B];

always @(posedge clk)
begin
    if(write_en)
        regfile[write_addr] <= data_in;
end

endmodule