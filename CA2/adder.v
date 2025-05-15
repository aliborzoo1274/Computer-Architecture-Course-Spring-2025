module adder(
        input [31:0] a,
        input [31:0] b,
        output [31:0] s,
        output c
);

        assign {c, s} = a + b;

endmodule