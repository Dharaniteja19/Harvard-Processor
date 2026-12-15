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


module eight_bit_cla_subtractor (
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    output reg [8:0] sum,
    output reg carry_out
);

wire [7:0] B_sub;
assign B_sub = ~B;

reg [17:0] kgp;
reg [7:0] A0,B0;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        kgp <= 0;
        A0 <= 0;
        B0 <= 0;
    end
    else begin
    
        kgp[1:0] <= 2'b11; // carry in = 1

        // Bit 0
        if(A[0] & B_sub[0])      kgp[3:2] <= 2'b11;
        else if(A[0] ^ B_sub[0]) kgp[3:2] <= 2'b01;
        else                     kgp[3:2] <= 2'b00;

        // Bit 1
        if(A[1] & B_sub[1])      kgp[5:4] <= 2'b11;
        else if(A[1] ^ B_sub[1]) kgp[5:4] <= 2'b01;
        else                     kgp[5:4] <= 2'b00;

        // Bit 2
        if(A[2] & B_sub[2])      kgp[7:6] <= 2'b11;
        else if(A[2] ^ B_sub[2]) kgp[7:6] <= 2'b01;
        else                     kgp[7:6] <= 2'b00;

        // Bit 3
        if(A[3] & B_sub[3])      kgp[9:8] <= 2'b11;
        else if(A[3] ^ B_sub[3]) kgp[9:8] <= 2'b01;
        else                     kgp[9:8] <= 2'b00;

        // Bit 4
        if(A[4] & B_sub[4])      kgp[11:10] <= 2'b11;
        else if(A[4] ^ B_sub[4]) kgp[11:10] <= 2'b01;
        else                     kgp[11:10] <= 2'b00;

        // Bit 5
        if(A[5] & B_sub[5])      kgp[13:12] <= 2'b11;
        else if(A[5] ^ B_sub[5]) kgp[13:12] <= 2'b01;
        else                     kgp[13:12] <= 2'b00;

        // Bit 6
        if(A[6] & B_sub[6])      kgp[15:14] <= 2'b11;
        else if(A[6] ^ B_sub[6]) kgp[15:14] <= 2'b01;
        else                     kgp[15:14] <= 2'b00;

        // Bit 7
        if(A[7] & B_sub[7])      kgp[17:16] <= 2'b11;
        else if(A[7] ^ B_sub[7]) kgp[17:16] <= 2'b01;
        else                     kgp[17:16] <= 2'b00;

        A0 <= A;
        B0 <= B_sub;
    end
end

// ---------------- STAGE 1 ----------------

wire [17:0] kgp2;
reg  [17:0] kgp2_reg;
reg [7:0] A1,B1;

assign kgp2[1:0] = kgp[1:0];

four_to_one_mux m0 (.sel(kgp[3:2]), .kgp(kgp[1:0]), .data_out(kgp2[3:2]));
four_to_one_mux m1 (.sel(kgp[5:4]), .kgp(kgp2[3:2]), .data_out(kgp2[5:4]));
four_to_one_mux m2 (.sel(kgp[7:6]), .kgp(kgp2[5:4]), .data_out(kgp2[7:6]));
four_to_one_mux m3 (.sel(kgp[9:8]), .kgp(kgp2[7:6]), .data_out(kgp2[9:8]));
four_to_one_mux m4 (.sel(kgp[11:10]), .kgp(kgp2[9:8]), .data_out(kgp2[11:10]));
four_to_one_mux m5 (.sel(kgp[13:12]), .kgp(kgp2[11:10]), .data_out(kgp2[13:12]));
four_to_one_mux m6 (.sel(kgp[15:14]), .kgp(kgp2[13:12]), .data_out(kgp2[15:14]));

assign kgp2[17:16] = kgp[17:16];

always @(posedge clk or posedge rst) begin
    if(rst) begin
        kgp2_reg <= 0;
        A1 <= 0;
        B1 <= 0;
    end
    else begin
        kgp2_reg <= kgp2;
        A1 <= A0;
        B1 <= B0;
    end
end

// ---------------- STAGE 2 ----------------

wire [17:0] kgp3;
reg  [17:0] kgp3_reg;
reg [7:0] A2,B2;

assign kgp3[1:0] = kgp2_reg[1:0];
assign kgp3[3:2] = kgp2_reg[3:2];

four_to_one_mux m7 (.sel(kgp2_reg[5:4]), .kgp(kgp3[1:0]), .data_out(kgp3[5:4]));
four_to_one_mux m8 (.sel(kgp2_reg[7:6]), .kgp(kgp3[3:2]), .data_out(kgp3[7:6]));
four_to_one_mux m9 (.sel(kgp2_reg[9:8]), .kgp(kgp3[5:4]), .data_out(kgp3[9:8]));
four_to_one_mux m10(.sel(kgp2_reg[11:10]), .kgp(kgp3[7:6]), .data_out(kgp3[11:10]));
four_to_one_mux m11(.sel(kgp2_reg[13:12]), .kgp(kgp3[9:8]), .data_out(kgp3[13:12]));
four_to_one_mux m12(.sel(kgp2_reg[15:14]), .kgp(kgp3[11:10]), .data_out(kgp3[15:14]));

assign kgp3[17:16] = kgp2_reg[17:16];

always @(posedge clk or posedge rst) begin
    if(rst) begin
        kgp3_reg <= 0;
        A2 <= 0;
        B2 <= 0;
    end
    else begin
        kgp3_reg <= kgp3;
        A2 <= A1;
        B2 <= B1;
    end
end

// ---------------- STAGE 3 ----------------

wire [17:0] kgp4;
reg  [17:0] kgp4_reg;
reg [7:0] A3,B3;

assign kgp4[1:0] = kgp3_reg[1:0];
assign kgp4[3:2] = kgp3_reg[3:2];
assign kgp4[5:4] = kgp3_reg[5:4];
assign kgp4[7:6] = kgp3_reg[7:6];

four_to_one_mux m13(.sel(kgp3_reg[9:8]), .kgp(kgp4[1:0]), .data_out(kgp4[9:8]));
four_to_one_mux m14(.sel(kgp3_reg[11:10]), .kgp(kgp4[3:2]), .data_out(kgp4[11:10]));
four_to_one_mux m15(.sel(kgp3_reg[13:12]), .kgp(kgp4[5:4]), .data_out(kgp4[13:12]));
four_to_one_mux m16(.sel(kgp3_reg[15:14]), .kgp(kgp4[7:6]), .data_out(kgp4[15:14]));

assign kgp4[17:16] = kgp3_reg[17:16];

always @(posedge clk or posedge rst) begin
    if(rst) begin
        kgp4_reg <= 0;
        A3 <= 0;
        B3 <= 0;
    end
    else begin
        kgp4_reg <= kgp4;
        A3 <= A2;
        B3 <= B2;
    end
end

// ---------------- FINAL SUM ----------------

wire [7:0] carry;

assign carry[0] = 1'b1;
assign carry[1] = kgp4_reg[2];
assign carry[2] = kgp4_reg[4];
assign carry[3] = kgp4_reg[6];
assign carry[4] = kgp4_reg[8];
assign carry[5] = kgp4_reg[10];
assign carry[6] = kgp4_reg[12];
assign carry[7] = kgp4_reg[14];

wire final_carry = (kgp4_reg[17:16]==2'b11) ? 1'b1 :
                   (kgp4_reg[17:16]==2'b00) ? 1'b0 :
                   carry[7];

always @(posedge clk or posedge rst) begin
    if(rst) begin
        sum <= 0;
        carry_out <= 0;
    end
    else begin
        sum[7:0] <= A3 ^ B3 ^ carry;
        sum[8] <= final_carry;
        carry_out <= final_carry;
    end
end

endmodule