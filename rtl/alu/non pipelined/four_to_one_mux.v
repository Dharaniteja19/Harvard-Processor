`ifndef HARVARD_FOUR_TO_ONE_MUX_V
`define HARVARD_FOUR_TO_ONE_MUX_V
module four_to_one_mux (
    input [1:0] sel,
    input [1:0] kgp,
    output reg [1:0] data_out
);
    always @(*) begin
        case (sel)
            2'b00: data_out = 2'b00;
            2'b01: data_out = kgp[1:0];
            2'b10: data_out = kgp[1:0];
            2'b11: data_out = 2'b11;
            default: data_out = 2'b00;
        endcase
    end
endmodule


`endif
