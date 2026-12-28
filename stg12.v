module stg12(input clk,rst,a,t5, output t0,t1);
wire w,y,u,v;
not (y,a);
and(u,t0,y);
or(w,u,t5);
and(v,a,t0);
Df_p df1(.clk(clk),.rst(rst),.D(w),.Q(t0));
Dff df2(.clk(clk),.rst(rst),.D(v),.Q(t1));
endmodule