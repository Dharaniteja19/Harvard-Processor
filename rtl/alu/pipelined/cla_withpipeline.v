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
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    output reg [8:0] sum,
    output reg carry_out
);

reg [17:0] kgp;
reg [7:0]  A0, B0;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        kgp <= 18'b0;
        A0   <= 8'b0;
        B0   <= 8'b0;
    end else begin
        kgp[1:0]   <= 2'b00;
        kgp[3:2]   <= {A[0], B[0]};
        kgp[5:4]   <= {A[1], B[1]};
        kgp[7:6]   <= {A[2], B[2]};
        kgp[9:8]   <= {A[3], B[3]};
        kgp[11:10] <= {A[4], B[4]};
        kgp[13:12] <= {A[5], B[5]};
        kgp[15:14] <= {A[6], B[6]};
        kgp[17:16] <= {A[7], B[7]};
        A0 <= A;
        B0 <= B;
    end
end

//stage 1
wire  [17:0] kgp2;
reg [17:0] kgp2_reg;
reg  [7:0]  A1, B1;

assign kgp2[1:0] = kgp[1:0];
four_to_one_mux mux0 (.sel(kgp[3:2]), .kgp(kgp[1:0]), .data_out(kgp2[3:2]));
four_to_one_mux mux1 (.sel(kgp[5:4]), .kgp(kgp2[3:2]), .data_out(kgp2[5:4]));
four_to_one_mux mux2 (.sel(kgp[7:6]), .kgp(kgp2[5:4]), .data_out(kgp2[7:6]));
four_to_one_mux mux3 (.sel(kgp[9:8]), .kgp(kgp2[7:6]), .data_out(kgp2[9:8]));
four_to_one_mux mux4 (.sel(kgp[11:10]), .kgp(kgp2[9:8]), .data_out(kgp2[11:10]));
four_to_one_mux mux5 (.sel(kgp[13:12]), .kgp(kgp2[11:10]), .data_out(kgp2[13:12]));
four_to_one_mux mux6 (.sel(kgp[15:14]), .kgp(kgp2[13:12]), .data_out(kgp2[15:14]));
assign kgp2[17:16] = kgp[17:16];



always @(posedge clk or posedge rst) begin
    if (rst) begin
        kgp2_reg <= 18'b0;
        A1   <= 8'b0;
        B1   <= 8'b0;
    end else begin
        kgp2_reg <= kgp2;
        A1   <= A0;
        B1   <= B0;
    end
end

wire[17:0] kgp3;
reg [17:0] kgp3_reg;
reg  [7:0]  A2, B2;

assign kgp3[1:0] = kgp2_reg[1:0];
assign kgp3[3:2] = kgp2_reg[3:2];

four_to_one_mux mux7 (.sel(kgp2_reg[5:4]), .kgp(kgp3[1:0]), .data_out(kgp3[5:4]));  
four_to_one_mux mux8 (.sel(kgp2_reg[7:6]), .kgp(kgp3[3:2]), .data_out(kgp3[7:6]));  
four_to_one_mux mux9 (.sel(kgp2_reg[9:8]), .kgp(kgp3[5:4]), .data_out(kgp3[9:8]));  
four_to_one_mux mux10 (.sel(kgp2_reg[11:10]), .kgp(kgp3[7:6]), .data_out(kgp3[11:10]));  
four_to_one_mux mux11 (.sel(kgp2_reg[13:12]), .kgp(kgp3[9:8]), .data_out(kgp3[13:12]));
four_to_one_mux mux12 (.sel(kgp2_reg[15:14]), .kgp(kgp3[11:10]), .data_out(kgp3[15:14])); 
assign kgp3[17:16] = kgp2_reg[17:16];

always @(posedge clk or posedge rst) begin
    if (rst) begin
        kgp3_reg <= 18'b0;
        A2   <= 8'b0;
        B2   <= 8'b0;
    end else begin
        kgp3_reg <= kgp3;
        A2   <= A1;
        B2   <= B1;
    end
end

wire[17:0] kgp4;
reg [17:0] kgp4_reg;
reg [7:0] A3, B3;


assign kgp4[1:0] = kgp3_reg[1:0];
assign kgp4[3:2] = kgp3_reg[3:2];
assign kgp4[5:4] = kgp3_reg[5:4];
assign kgp4[7:6] = kgp3_reg[7:6];

four_to_one_mux mux13 (.sel(kgp3_reg[9:8]), .kgp(kgp4[1:0]), .data_out(kgp4[9:8]));  
four_to_one_mux mux14 (.sel(kgp3_reg[11:10]), .kgp(kgp4[3:2]), .data_out(kgp4[11:10]));
four_to_one_mux mux15 (.sel(kgp3_reg[13:12]), .kgp(kgp4[5:4]), .data_out(kgp4[13:12]));
four_to_one_mux mux16 (.sel(kgp3_reg[15:14]), .kgp(kgp4[7:6]), .data_out(kgp4[15:14]));
assign kgp4[17:16] = kgp3_reg[17:16];

always @(posedge clk or posedge rst) begin
    if (rst) begin
        kgp4_reg <= 18'b0;
        A3   <= 8'b0;
        B3   <= 8'b0;
    end else begin
        kgp4_reg <= kgp4;
        A3   <= A2;
        B3   <= B2;
    end
end

wire[7:0] result;
reg [7:0] result_reg;
wire final_carry;

assign result[0] = 1'b0;
assign result[1] = kgp4_reg[2];
assign result[2] = kgp4_reg[4];
assign result[3] = kgp4_reg[6];
assign result[4] = kgp4_reg[8];
assign result[5] = kgp4_reg[10];
assign result[6] = kgp4_reg[12];
assign result[7] = kgp4_reg[14];

assign final_carry =
    (kgp4_reg[17:16] == 2'b00) ? 1'b0 :
    (kgp4_reg[17:16] == 2'b11) ? 1'b1 :
    result[7];

always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 8'b0;
        sum        <= 9'b0;
        carry_out  <= 1'b0;
    end else begin
        carry_out <= final_carry;
        sum[8]    <= final_carry;
        sum[7:0]  <= A3 ^ B3 ^ result;
    end
end



endmodule