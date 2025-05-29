module alu (
    input [7:0] a, b,
    input [2:0] control,
    output reg [7:0] result
);

    always @(control) begin
        case(control)
            3'b000: result = a + b;
            3'b001: result = a - b;
            3'b010: result = a & b;
            3'b011: result = ~a;
            default: result = 8'b0;
        endcase
    end

endmodule