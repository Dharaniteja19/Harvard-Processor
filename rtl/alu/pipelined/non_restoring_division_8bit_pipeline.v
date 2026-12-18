`include "non_restoring_division_stage.v"
module non_restoring_division_8bit (
    input clk,
    input rst,
    input [7:0] QQ,
    input [7:0] M,
    output reg [7:0] quotient,
    output reg [7:0] remainder 
);

wire [8:0] AA;
wire [8:0] AA0;
wire [7:0] QQ0;
reg [8:0] AA0_reg;
reg [7:0] QQ0_reg;
reg [7:0] M0_reg;

assign AA = 9'b0;
non_restoring_division_stage stage0 (.A_in(AA),.Q_in(QQ),.M(M),.A_out(AA0),.Q_out(QQ0));
always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA0_reg <= 9'b0;
        QQ0_reg <= 8'b0;
        M0_reg <= 8'b0;
    end else begin
        AA0_reg <= AA0;
        QQ0_reg <= QQ0;
        M0_reg <= M;
    end
end

wire [8:0] AA1;
wire [7:0] QQ1;
reg [8:0] AA1_reg;
reg [7:0] QQ1_reg;
reg [7:0] M1_reg;
non_restoring_division_stage stage1 (.A_in(AA0_reg),.Q_in(QQ0_reg),.M(M0_reg),.A_out(AA1),.Q_out(QQ1));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA1_reg <= 9'b0;
        QQ1_reg <= 8'b0;
        M1_reg <= 8'b0;
    end else begin
        AA1_reg <= AA1;
        QQ1_reg <= QQ1;
        M1_reg <= M0_reg;
    end
end

wire [8:0] AA2;
wire [7:0] QQ2;
reg [8:0] AA2_reg;
reg [7:0] QQ2_reg;
reg [7:0] M2_reg;
non_restoring_division_stage stage2 (.A_in(AA1_reg),.Q_in(QQ1_reg),.M(M1_reg),.A_out(AA2),.Q_out(QQ2));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA2_reg <= 9'b0;
        QQ2_reg <= 8'b0;
        M2_reg <= 8'b0;

    end else begin
        AA2_reg <= AA2;
        QQ2_reg <= QQ2;
        M2_reg <= M1_reg;
    end
end

wire [8:0] AA3;
wire [7:0] QQ3;
reg [8:0] AA3_reg;
reg [7:0] QQ3_reg;
reg [7:0] M3_reg;
non_restoring_division_stage stage3 (.A_in(AA2_reg),.Q_in(QQ2_reg),.M(M2_reg),.A_out(AA3),.Q_out(QQ3));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA3_reg <= 9'b0;
        QQ3_reg <= 8'b0;
        M3_reg <= 8'b0;

    end else begin
        AA3_reg <= AA3;
        QQ3_reg <= QQ3;
        M3_reg <= M2_reg;
    end
end

wire [8:0] AA4;
wire [7:0] QQ4;
reg [8:0] AA4_reg;
reg [7:0] QQ4_reg;
reg [7:0] M4_reg;
non_restoring_division_stage stage4 (.A_in(AA3_reg),.Q_in(QQ3_reg),.M(M3_reg),.A_out(AA4),.Q_out(QQ4));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA4_reg <= 9'b0;
        QQ4_reg <= 8'b0;
        M4_reg <= 8'b0;
    end else begin
        AA4_reg <= AA4;
        QQ4_reg <= QQ4;
        M4_reg <= M3_reg;
    end
end

wire [8:0] AA5;
wire [7:0] QQ5; 
reg [8:0] AA5_reg;
reg [7:0] QQ5_reg;
reg [7:0] M5_reg;
non_restoring_division_stage stage5 (.A_in(AA4_reg),.Q_in(QQ4_reg),.M(M4_reg),.A_out(AA5),.Q_out(QQ5));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA5_reg <= 9'b0;
        QQ5_reg <= 8'b0;
        M5_reg <= 8'b0;
    end else begin
        AA5_reg <= AA5;
        QQ5_reg <= QQ5;
        M5_reg <= M4_reg;
    end
end

wire [8:0] AA6;
wire [7:0] QQ6;
reg [8:0] AA6_reg;
reg [7:0] QQ6_reg;
reg [7:0] M6_reg;
non_restoring_division_stage stage6 (.A_in(AA5_reg),.Q_in(QQ5_reg),.M(M5_reg),.A_out(AA6),.Q_out(QQ6));

always @(posedge clk or posedge rst) begin
    if (rst) begin
        AA6_reg <= 9'b0;
        QQ6_reg <= 8'b0;
        M6_reg <= 8'b0;
    end else begin
        AA6_reg <= AA6;
        QQ6_reg <= QQ6;
        M6_reg <= M5_reg;
    end
end

wire [8:0] AA7;
wire [7:0] QQ7;

non_restoring_division_stage stage7 (.A_in(AA6_reg),.Q_in(QQ6_reg),.M(M6_reg),.A_out(AA7),.Q_out(QQ7));

// Restore a negative partial remainder with the matching delayed divisor.
wire [8:0] restored = AA7[8] ? AA7 + {1'b0, M6_reg} : AA7;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        quotient <= 8'b0;
        remainder <= 8'b0;
    end else begin
        quotient <= QQ7;
        remainder <= restored[7:0];
    end
end

endmodule
