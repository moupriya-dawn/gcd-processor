module subtractor(
    input a3, a2, a1, a0,
    input b3, b2, b1, b0,
    output d3, d2, d1, d0
);

wire [3:0] A, B, D;

assign A = {a3, a2, a1, a0};
assign B = {b3, b2, b1, b0};

assign D = A - B;

assign {d3, d2, d1, d0} = D;

endmodule