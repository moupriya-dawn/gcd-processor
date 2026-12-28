module mux2_reg(input b0,b1,b2,b3,clk,rst,T5 ,output Q3,Q2,Q1,Q0 );
wire y0,y1,y2,y3;
mux2 mz(.a0(Q0),.b0(b0),.a1(Q1),.b1(b1),.a2(Q2),.b2(b2),.a3(Q3),.b3(b3),.sel(T5),.y0(y0),.y1(y1),.y2(y2),.y3(y3));
reg4 rz(.clk(clk),.rst(rst),.d3(y3), .d2(y2), .d1(y1), .d0(y0), .q3(Q3), .q2(Q2), .q1(Q1), .q0(Q0) );
endmodule