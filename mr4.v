module mr4(input i3,i2,i1,i0,t0,tn,a3,a2,a1,a0,clk,rst,output do3,do2,do1,do0 );
wire di3,di2,di1,di0;
mux41 m3(.I0(do3),.I1(i3),.I2(a3),.S0(t0),.S1(tn),.Y(di3));
mux41 m2(.I0(do2),.I1(i2),.I2(a2),.S0(t0),.S1(tn),.Y(di2));
mux41 m1(.I0(do1),.I1(i1),.I2(a1),.S0(t0),.S1(tn),.Y(di1));
mux41 m0(.I0(do0),.I1(i0),.I2(a0),.S0(t0),.S1(tn),.Y(di0));
reg4 r1(.clk(clk),.rst(rst),.d3(di3),.d2(di2),.d1(di1),.d0(di0),.q3(do3),.q2(do2),.q1(do1),.q0(do0));
endmodule

