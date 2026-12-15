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



module eight_bit_cla (
    input [7:0] A, input [7:0] B, input cin, output [7:0] sum, output carry_out
);
wire[17:0] kgp;
assign kgp[1:0] = (cin) ? 2'b11 : 2'b00;
assign kgp[3:2] = {A[0], B[0]};
assign kgp[5:4] = {A[1], B[1]};
assign kgp[7:6] = {A[2], B[2]};
assign kgp[9:8] = {A[3], B[3]};
assign kgp[11:10] = {A[4], B[4]};
assign kgp[13:12] = {A[5], B[5]};
assign kgp[15:14] = {A[6], B[6]};
assign kgp[17:16] = {A[7], B[7]};
//Stage 1
wire[15:0] kgp2;
assign kgp2[1:0] = kgp[1:0];
four_to_one_mux mux0 (.sel(kgp[3:2]), .kgp(kgp[1:0]), .data_out(kgp2[3:2]));
four_to_one_mux mux1 (.sel(kgp[5:4]), .kgp(kgp2[3:2]), .data_out(kgp2[5:4]));
four_to_one_mux mux2 (.sel(kgp[7:6]), .kgp(kgp2[5:4]), .data_out(kgp2[7:6]));
four_to_one_mux mux3 (.sel(kgp[9:8]), .kgp(kgp2[7:6]), .data_out(kgp2[9:8]));
four_to_one_mux mux4 (.sel(kgp[11:10]), .kgp(kgp2[9:8]), .data_out(kgp2[11:10]));
four_to_one_mux mux5 (.sel(kgp[13:12]), .kgp(kgp2[11:10]), .data_out(kgp2[13:12]));
four_to_one_mux mux6 (.sel(kgp[15:14]), .kgp(kgp2[13:12]), .data_out(kgp2[15:14]));

//Stage 2
wire[15:0] kgp3;
assign kgp3[1:0] = kgp2[1:0];
assign kgp3[3:2] = kgp2[3:2];

four_to_one_mux mux7 (.sel(kgp2[5:4]), .kgp(kgp3[1:0]), .data_out(kgp3[5:4]));  
four_to_one_mux mux8 (.sel(kgp2[7:6]), .kgp(kgp3[3:2]), .data_out(kgp3[7:6]));  
four_to_one_mux mux9 (.sel(kgp2[9:8]), .kgp(kgp3[5:4]), .data_out(kgp3[9:8]));  
four_to_one_mux mux10 (.sel(kgp2[11:10]), .kgp(kgp3[7:6]), .data_out(kgp3[11:10]));  
four_to_one_mux mux11 (.sel(kgp2[13:12]), .kgp(kgp3[9:8]), .data_out(kgp3[13:12]));
four_to_one_mux mux12 (.sel(kgp2[15:14]), .kgp(kgp3[11:10]), .data_out(kgp3[15:14])); 
//Stage 3
wire[15:0] kgp4;
assign kgp4[1:0] = kgp3[1:0];
assign kgp4[3:2] = kgp3[3:2];
assign kgp4[5:4] = kgp3[5:4];
assign kgp4[7:6] = kgp3[7:6];

four_to_one_mux mux13 (.sel(kgp3[9:8]), .kgp(kgp4[1:0]), .data_out(kgp4[9:8]));  
four_to_one_mux mux14 (.sel(kgp3[11:10]), .kgp(kgp4[3:2]), .data_out(kgp4[11:10]));
four_to_one_mux mux15 (.sel(kgp3[13:12]), .kgp(kgp4[5:4]), .data_out(kgp4[13:12]));
four_to_one_mux mux16 (.sel(kgp3[15:14]), .kgp(kgp4[7:6]), .data_out(kgp4[15:14]));

//Sum Generation
wire[7:0] result;
assign result[0] = cin;
assign result[1] = kgp4[2];
assign result[2] = kgp4[4];
assign result[3] = kgp4[6];
assign result[4] = kgp4[8];
assign result[5] = kgp4[10];
assign result[6] = kgp4[12];
assign result[7] = kgp4[14];

//Carry  Generation
assign carry_out =(kgp[17:16] == 2'b00) ? 1'b0 :(kgp[17:16] == 2'b11) ? 1'b1 :result[7];
//assign sum[8] = carry_out;

assign sum[7] = A[7] ^ B[7] ^ result[7];
assign sum[6] = A[6] ^ B[6] ^ result[6];
assign sum[5] = A[5] ^ B[5] ^ result[5];
assign sum[4] = A[4] ^ B[4] ^ result[4];
assign sum[3] = A[3] ^ B[3] ^ result[3];
assign sum[2] = A[2] ^ B[2] ^ result[2];
assign sum[1] = A[1] ^ B[1] ^ result[1];
assign sum[0] = A[0] ^ B[0] ^ result[0];
// assign sum[7:0]  = A[7:0] ^ B[7:0] ^ result[7:0];


endmodule