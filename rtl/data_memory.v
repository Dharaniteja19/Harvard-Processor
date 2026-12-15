module data_memory(
    input clk,
    input write_en,

    input [7:0] read_addr,
    input [7:0] write_addr,

    input [7:0] data_in,
    output [7:0] data_out
);

reg [7:0] memory [255:0];

assign data_out = memory[read_addr];

always @(posedge clk)
begin
    if(write_en)
        memory[write_addr] <= data_in;
end

endmodule