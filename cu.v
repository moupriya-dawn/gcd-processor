module cu(input clk,rst,a,b,c,output t5,t4,t3,t2,t1,t0);
stg12 st1(.clk(clk),.rst(rst),.a(a),.t5(t5),.t0(t0),.t1(t1));
stg3 st2(.b(b),.c(c),.clk(clk),.rst(rst),.t1(t1),.t2(t2),.t3(t3),.t4(t4),.t5(t5));
endmodule