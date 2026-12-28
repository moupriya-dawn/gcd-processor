module cudu1(input a,clk,rst,x3,x2,x1,x0,y3,y2,y1,y0, output o3,o2,o1,o0,t5,t4,t3,t2,t1,t0);
wire b,c;
//nand (clk,CLK,clkb);
//nand (clkb,~CLK,clk);
cclk u_clkdiv(.clk_100mhz(clk),.clk_05hz(clks));

cu co(.clk(clks),.rst(rst),.a(a),.b(b),.c(c),.t5(t5),.t4(t4),.t3(t3),.t2(t2),.t1(t1),.t0(t0));
dug da(.x3(x3),.x2(x2),.x1(x1),.x0(x0),.y3(y3),.y2(y2),.y1(y1),.y0(y0),.t1(t1),.t3(t3),.t4(t4),.t5(t5) ,.o3(o3),.o2(o2),.o1(o1),.o0(o0),.lt(c),.neq(b),.clk(~clks),.rst(1'b0));
endmodule