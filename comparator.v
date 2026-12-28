module comparator(
    input a3, a2, a1, a0,
    input b3, b2, b1, b0,
    output lt,   // A < B
    output neq   // A != B
);

wire e3, e2, e1, e0;

// Equality of each bit
assign e3 = ~(a3 ^ b3);
assign e2 = ~(a2 ^ b2);
assign e1 = ~(a1 ^ b1);
assign e0 = ~(a0 ^ b0);

// Not equal (if any bit is different)
assign neq = ~(e3 & e2 & e1 & e0);

// Less than (MSB priority)
assign lt = (~a3 & b3) |
            (e3 & ~a2 & b2) |
            (e3 & e2 & ~a1 & b1) |
            (e3 & e2 & e1 & ~a0 & b0);

endmodule