module stg3(input b,c,clk,rst,t1, output t2,t3,t4,t5);
wire e,f,u,v,w,d3,d4,d5;
not(e,b);
not(f,c);
or(v,t3,t4);
or(u,v,t1);
Dff df3(.clk(clk),.rst(rst),.D(u),.Q(t2));
and(w,t2,b);
and(d3,w,c);
and(d4,w,f);
and(d5,t2,e);
Dff df4(.clk(clk),.rst(rst),.D(d3),.Q(t3));
Dff df5(.clk(clk),.rst(rst),.D(d4),.Q(t4));
Dff df6(.clk(clk),.rst(rst),.D(d5),.Q(t5));
endmodule