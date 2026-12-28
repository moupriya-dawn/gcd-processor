module dug(input x3,x2,x1,x0,y3,y2,y1,y0,t1,t3,t4,t5,clk,rst ,output o3,o2,o1,o0,lt,neq);
wire s3,s2,s1,s0,u3,u2,u1,u0,dx3,dx2,dx1,dx0,dy3,dy2,dy1,dy0;
subtractor y_x(.a3(dy3),.a2(dy2),.a1(dy1),.a0(dy0),.b3(dx3),.b2(dx2),.b1(dx1),.b0(dx0),.d3(s3),.d2(s2),.d1(s1),.d0(s0));
subtractor x_y(.a3(dx3),.a2(dx2),.a1(dx1),.a0(dx0),.b3(dy3),.b2(dy2),.b1(dy1),.b0(dy0),.d3(u3),.d2(u2),.d1(u1),.d0(u0));
mr4 mrx(.i3(x3),.i2(x2),.i1(x1),.i0(x0),.t0(t1),.tn(t4),.a3(u3),.a2(u2),.a1(u1),.a0(u0),.clk(clk),.rst(rst),.do3(dx3),.do2(dx2),.do1(dx1),.do0(dx0));
mr4 mry(.i3(y3),.i2(y2),.i1(y1),.i0(y0),.t0(t1),.tn(t3),.a3(s3),.a2(s2),.a1(s1),.a0(s0),.clk(clk),.rst(rst),.do3(dy3),.do2(dy2),.do1(dy1),.do0(dy0));
comparator cp(.a3(dx3),.a2(dx2),.a1(dx1),.a0(dx0),.b3(dy3),.b2(dy2),.b1(dy1),.b0(dy0),.lt(lt),.neq(neq));
mux2_reg z(.b0(dx0),.b1(dx1),.b2(dx2),.b3(dx3),.clk(clk),.rst(rst),.T5(t5),.Q3(o3),.Q2(o2),.Q1(o1),.Q0(o0));
endmodule