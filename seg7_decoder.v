`timescale 1ns / 1ps

module seg7_decoder(
    input x0,x1,x2,x3,
    input y0,y1,y2,y3,
    input clk,
    input rst,
    input a,

    output reg [6:0] seg,   // {g,f,e,d,c,b,a}
    output dp,
    output [3:0] an,

    output o0,o1,o2,o3,
    output t0,t1,t2,t3,t4,t5
);

// ================= GCD MODULE =================
cudu1 u1(
    .x0(x0), .x1(x1), .x2(x2), .x3(x3),
    .y0(y0), .y1(y1), .y2(y2), .y3(y3),
    .clk(clk), .rst(rst), .a(a),
    .o0(o0), .o1(o1), .o2(o2), .o3(o3),
    .t0(t0), .t1(t1), .t2(t2), .t3(t3), .t4(t4), .t5(t5)
);
// ================= DATA =================
wire [3:0] data;
assign data = {o3,o2,o1,o0};

// ================= CONTROL =================
assign dp = 1'b1;          // OFF
assign an = 4'b1110;       // enable only rightmost digit

// ================= 7-SEG DECODER =================
// seg = {g,f,e,d,c,b,a}  (ACTIVE LOW)

always @(*) begin
    case (data)
        4'h0: seg = 7'b1000000; // 0
        4'h1: seg = 7'b1111001; // 1
        4'h2: seg = 7'b0100100; // 2
        4'h3: seg = 7'b0110000; // 3
        4'h4: seg = 7'b0011001; // 4
        4'h5: seg = 7'b0010010; // 5
        4'h6: seg = 7'b0000010; // 6
        4'h7: seg = 7'b1111000; // 7
        4'h8: seg = 7'b0000000; // 8
        4'h9: seg = 7'b0010000; // 9
        4'hA: seg = 7'b0001000; // A
        4'hB: seg = 7'b0000011; // b
        4'hC: seg = 7'b1000110; // C
        4'hD: seg = 7'b0100001; // d
        4'hE: seg = 7'b0000110; // E
        4'hF: seg = 7'b0001110; // F
        default: seg = 7'b1111111; // OFF
    endcase
end

endmodule

