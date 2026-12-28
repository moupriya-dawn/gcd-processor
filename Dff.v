module Dff(
    output reg Q,
    input D, clk,rst
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        Q <= 0;
    else
        Q <= D;
end

endmodule