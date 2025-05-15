module extend(
        input [31:7] instruction,
        input [2:0] sel,
        output [31:0] out
);
        
        assign out = 
                sel == 3'b000 ? {{21{instruction[31]}}, instruction[30:20]} : // I-Type
                sel == 3'b001 ? {{21{instruction[31]}}, instruction[30:25], instruction[11:7]} : // S-Type
                sel == 3'b010 ? {{20{instruction[31]}}, instruction[7], instruction[30:25], instruction[11:8], 1'b0} : // B-Type
                sel == 3'b100 ? {instruction[31], instruction[30:20], instruction[19:12], 12'b0} : // U-Type
                sel == 3'b011 ?  {{12{instruction[31]}}, instruction[19:12], instruction[20], instruction[30:25], instruction[24:21], 1'b0} : // J-Type
                32'bx;
endmodule