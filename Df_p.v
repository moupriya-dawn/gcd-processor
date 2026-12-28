module Df_p(
    output reg Q,
    input D, clk,rst
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        Q <= 1;
    else
        Q <= D;
end

endmodule