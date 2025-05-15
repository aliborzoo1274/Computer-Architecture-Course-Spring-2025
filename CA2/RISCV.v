module RISCV(
        input clk,
        input rst
);

        wire mem_wr, reg_write, ALU_src, ALU_sign;
        wire zero;
        wire [2:0] f3;
        wire [2:0] Imm_src, ALU_ctrl;
        wire [6:0] opcode, f7;
        wire [1:0] res_src, PC_src;

        datapath dp(
                .clk(clk),
                .rst(rst),
                .mem_wr(mem_wr),
                .ALU_src(ALU_src), 
                .reg_write(reg_write),
                .PC_src(PC_src),
                .res_src(res_src), 
                .Imm_src(Imm_src),
                .ALU_ctrl(ALU_ctrl),
                .Zero(zero),
                .ALU_sign(ALU_sign), 
                .funct3(f3),
                .funct7(f7),
                .op(opcode)
        );
                       
        controller controller(
                .zero_flag(zero),
                .alu_sign(ALU_sign),
                .func3(f3),
                .func7(f7), 
                .instr_opcode(opcode),
                .mem_write_en(mem_wr),
                .alu_src_sel(ALU_src),
                .reg_write_en(reg_write), 
                .pc_src_sel(PC_src),
                .result_src_sel(res_src),
                .imm_type_sel(Imm_src),
                .alu_ctrl_sel(ALU_ctrl)
        );
        
endmodule