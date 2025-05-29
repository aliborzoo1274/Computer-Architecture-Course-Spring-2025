`define IF 4'b0000
`define ID 4'b0001
`define R_TYPE 4'b0010
`define NOT 4'b0011
`define ADD 4'b0100
`define SUB 4'b0101
`define AND 4'b0110
`define PUSH 4'b0111
`define POP 4'b1000
`define JMP 4'b1001
`define JZ 4'b1010

module controller (
    input clk, rst,
    input [2:0] opcode,
    output reg PC_wr, PC_wr_con, PC_src,
    output reg IorD, mem_wr, IR_wr,
    output reg [2:0] ALU_op,
    output reg ALU_src_a, ALU_src_b,
    output reg push, push_sel, pop,
    output reg en_a, en_b
);

    reg [3:0] ps, ns;

    always @(posedge clk or posedge rst) begin
        if (rst)
            ps <= `IF;
        else
            ps <= ns;
    end

    always @(ps, opcode) begin
        case (ps)

            `IF: ns = `ID;

            `ID: begin
                case(opcode)
                    3'b000, 3'b001, 3'b010, 3'b011: ns = `R_TYPE;
                    3'b100: ns = `PUSH;
                    3'b101: ns = `POP;
                    3'b110: ns = `JMP;
                    3'b111: ns = `JZ;
                endcase
            end

            `R_TYPE: begin
                case(opcode)
                    3'b000: ns = `ADD;
                    3'b001: ns = `SUB;
                    3'b010: ns = `AND;
                    3'b011: ns = `NOT;
                endcase
            end

            `ADD: ns = `NOT;

            `SUB: ns = `NOT;

            `AND: ns = `NOT;

            `NOT: ns = `IF;

            `PUSH: ns = `IF;

            `POP: ns = `IF;

            `JMP: ns = `IF;

            `JZ: ns = `IF;

            default: ns = `IF;

        endcase
    end

    always @(ps) begin

        PC_wr = 1'b0;
        PC_wr_con = 1'b0;
        mem_wr = 1'b0;
        IR_wr = 1'b0;
        push = 1'b0;
        pop = 1'b0;
        en_a = 1'b0;
        en_b = 1'b0;

        case (ps)

            `IF: begin
                PC_wr = 1'b1;
                IorD = 1'b0;
                IR_wr = 1'b1;
                ALU_op = 3'b000;
                ALU_src_a = 1'b0;
                ALU_src_b = 1'b0;
                PC_src = 1'b0;
            end

            `ID: begin
                en_a = 1'b1;
                ALU_op = 3'b011;
                ALU_src_a = 1'b1;
                ALU_src_b = 1'b1;
                case (opcode)
                    3'b000, 3'b001, 3'b010, 3'b011: pop = 1'b1;
                endcase
            end

            `R_TYPE: begin
                en_b = 1'b1;
            end

            `ADD: begin
                ALU_op = 3'b000;
                pop = 1'b1;
            end

            `SUB: begin
                ALU_op = 3'b001;
                pop = 1'b1;
            end

            `AND: begin
                ALU_op = 3'b010;
                pop = 1'b1;
            end

            `NOT: begin
                push_sel = 1'b1;
                push = 1'b1;
                ALU_op = 3'b001;
            end

            `PUSH: begin
                push_sel = 1'b0;
                push = 1'b1;
                IorD = 1'b1;
            end

            `POP: begin
                mem_wr = 1'b1;
                pop = 1'b1;
                IorD = 1'b1;
            end

            `JMP: begin
                PC_wr = 1'b1;
                PC_src = 1'b1;
            end

            `JZ: begin
                PC_wr_con = 1'b1;
                PC_src = 1'b1;
            end

        endcase
    end

endmodule