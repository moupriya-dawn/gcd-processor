module mux41 (
    input I0,      // Input 0
    input I1,      // Input 1
    input I2,      // Input 2
    input S0,      // Select line 0
    input S1,      // Select line 1
    output reg Y   // Output
);
wire I3;

always @(*) 
begin
    case ({S1, S0})
        2'b00: Y = I0;
        2'b01: Y = I1;
        2'b10: Y = I2;
        default: Y = 1'b0;
    endcase
end

endmodule
