module cclk(
    input clk_100mhz,
    output reg clk_05hz
);

reg [26:0] counter = 0; // 27 bits to count up to 100,000,000

always @(posedge clk_100mhz) begin
    if (counter == 24_999_999) begin
        counter  <= 0;
        clk_05hz <= ~clk_05hz; // toggle every 1 second
    end
    else begin
        counter <= counter + 1;
    end
end

endmodule