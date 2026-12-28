module reg4 (
    input clk,
    input rst,
    input d3, d2, d1, d0,     // Parallel inputs
    output reg q3, q2, q1, q0 // Parallel outputs
);

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        q3 <= 0;
        q2 <= 0;
        q1 <= 0;
        q0 <= 0;
    end
    else
    begin
        q3 <= d3;
        q2 <= d2;
        q1 <= d1;
        q0 <= d0;       
    end
end
endmodule