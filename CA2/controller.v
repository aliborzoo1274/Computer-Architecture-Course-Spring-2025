`define IMM_I 3'b000
`define IMM_S 3'b001
`define IMM_B 3'b010
`define IMM_U 3'b100
`define IMM_J 3'b011
`define OPCODE_LW 7'b0000011
`define OPCODE_SW 7'b0100011
`define OPCODE_BRANCH 7'b1100011
`define OPCODE_LUI 7'b0110111
`define OPCODE_JALR 7'b1100111
`define OPCODE_JAL 7'b1101111
`define OPCODE_RTYPE 7'b0110011
`define OPCODE_ITYPE 7'b0010011
`define FUNC3_BEQ 3'b000
`define FUNC3_BNE 3'b001
`define FUNC3_ADD 3'b000
`define FUNC7_ADD 7'b0000000
`define FUNC3_ADDI 3'b000
`define FUNC3_SUB 3'b000
`define FUNC7_SUB 7'b0100000
`define FUNC3_AND 3'b111
`define FUNC3_OR 3'b110
`define FUNC3_SLT 3'b010
`define PC_NEXT_PLUS4 2'b00
`define PC_NEXT_BRANCH 2'b01
`define ALU_OP_SUB 3'b001
`define ALU_OP_ADD 3'b000
`define ALU_OP_AND 3'b010
`define ALU_OP_OR 3'b011
`define ALU_OP_SLT 3'b101

module controller(
        input zero_flag,
        input alu_sign,
        input [2:0] func3,
        input [6:0] func7,
        input [6:0] instr_opcode,
        output reg mem_write_en,
        output reg alu_src_sel,
        output reg reg_write_en,
        output reg [1:0] pc_src_sel,
        output reg [1:0] result_src_sel,
        output reg [2:0] imm_type_sel,
        output reg [2:0] alu_ctrl_sel
);

        reg [1:0] alu_op_type;

        always @(instr_opcode, func3, func7)
        begin
                {pc_src_sel, result_src_sel, mem_write_en, alu_ctrl_sel, alu_src_sel, imm_type_sel, reg_write_en, alu_op_type} = 15'b0;
                case (instr_opcode)
                        `OPCODE_LW:
                        begin
                                alu_src_sel = 1'b1;
                                imm_type_sel = `IMM_I;
                                alu_op_type = 2'b00;
                                result_src_sel = 2'b01;
                                reg_write_en = 1'b1;
                        end

                        `OPCODE_ITYPE:
                        begin
                                alu_src_sel = 1'b1;
                                imm_type_sel = `IMM_I;
                                alu_op_type = 2'b10;
                                result_src_sel = 2'b00;
                                reg_write_en = 1'b1;
                        end

                        `OPCODE_SW:
                        begin
                                alu_src_sel = 1'b1;
                                imm_type_sel = `IMM_S;
                                alu_op_type = 2'b00;
                                mem_write_en = 1'b1;
                        end
                        
                        `OPCODE_BRANCH:
                        begin
                                alu_src_sel = 1'b1;
                                imm_type_sel = `IMM_B;
                                alu_op_type = 2'b01;
                                if (func3 == `FUNC3_BEQ)
                                        pc_src_sel = zero_flag ? `PC_NEXT_BRANCH : `PC_NEXT_PLUS4;
                                else if (func3 == `FUNC3_BNE)
                                        pc_src_sel = ~zero_flag ? `PC_NEXT_BRANCH : `PC_NEXT_PLUS4;
                        end

                        `OPCODE_RTYPE:
                        begin
                                reg_write_en = 1'b1;
                                alu_op_type = 2'b10;
                        end

                        `OPCODE_LUI:
                        begin
                                reg_write_en = 1'b1;
                                result_src_sel = 2'b11;
                                imm_type_sel = `IMM_U;
                        end

                        `OPCODE_JALR:
                        begin
                                alu_src_sel = 1'b1;
                                reg_write_en = 1'b1;
                                pc_src_sel = 2'b10;
                                result_src_sel = 2'b10;
                                imm_type_sel = `IMM_I;
                                alu_op_type = 2'b00;
                        end

                        `OPCODE_JAL:
                        begin
                                alu_src_sel = 1'b1;
                                reg_write_en = 1'b1;
                                pc_src_sel = 2'b01;
                                result_src_sel = 2'b10;
                                imm_type_sel = `IMM_J;
                                alu_op_type = 2'b00;
                        end

                        default:
                                {pc_src_sel, result_src_sel, mem_write_en, alu_ctrl_sel, alu_src_sel, imm_type_sel, reg_write_en, alu_op_type} = 15'b0;
                endcase
        end

        always @(alu_op_type)
        begin
                case (alu_op_type) 
                        2'b00:
                                alu_ctrl_sel = `ALU_OP_ADD;
                        2'b01:
                                alu_ctrl_sel = `ALU_OP_SUB;
                        2'b10:
                        begin
                                if (func3 == `FUNC3_ADDI && instr_opcode == `OPCODE_ITYPE)
                                        alu_ctrl_sel = `ALU_OP_ADD;

                                if (func3 == `FUNC3_ADD && func7 == `FUNC7_ADD)
                                        alu_ctrl_sel = `ALU_OP_ADD;
                                
                                if (func3 == `FUNC3_SUB && func7 == `FUNC7_SUB)
                                        alu_ctrl_sel = `ALU_OP_SUB;
                                
                                if (func3 == `FUNC3_AND)
                                        alu_ctrl_sel = `ALU_OP_AND;
                                
                                if (func3 == `FUNC3_OR)
                                        alu_ctrl_sel = `ALU_OP_OR;
                                
                                if (func3 == `FUNC3_SLT)
                                        alu_ctrl_sel = `ALU_OP_SLT;
                        end
                endcase
        end

endmodule