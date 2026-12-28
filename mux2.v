module mux2(
    input a0, b0,
    input a1, b1,
    input a2, b2,
    input a3, b3,
    input sel,
    output y0, y1,
    output y2, y3
);

// 4 separate 2:1 MUX

assign y0 = (~sel & a0) | (sel & b0);
assign y1 = (~sel & a1) | (sel & b1);
assign y2 = (~sel & a2) | (sel & b2);
assign y3 = (~sel & a3) | (sel & b3);

endmodule