module datapath(
        input clk,
        input rst,
        input ALU_src,
        input reg_write,
        input mem_wr,
        input [1:0] PC_src,
        input [1:0] res_src,
        input [2:0] Imm_src,
        input [2:0] ALU_ctrl,
        output ALU_sign,
        output Zero,
        output [2:0] funct3,
        output [6:0] funct7,
        output [6:0] op
);

        wire [31:0] instr;
        wire [31:0] src1;
        wire [31:0] pre_src2;
        wire [31:0] src2;
        wire [31:0] imm_ext;
        wire [31:0] ALU_res;
        wire [31:0] PC_out;
        wire [31:0] PC_next;
        wire [31:0] PC_plus4;
        wire [31:0] PC_tar;
        wire [31:0] Mem_read_data;
        wire [31:0] rf_write_data;

        wire co1;
        wire co2;

        mux4to1 PCInMux(
                .in0(PC_plus4),
                .in1(PC_tar),
                .in2(ALU_res),
                .in3(32'bx),
                .sel(PC_src),
                .out(PC_next)
        );

        register PC(
                .clk(clk),
                .rst(rst),
                .in(PC_next),
                .out(PC_out)
        );

        instr_mem_unit instruction_mem(
                .addr_in(PC_out),
                .instr_out(instr)
        );

        adder PCIncrementBy4(
                .a(PC_out),
                .b(32'd4),
                .s(PC_plus4),
                .c(co1)
        );

        reg_file_unit reg_file(
                .clk(clk),
                .rst(rst),
                .read_addr1(instr[19:15]),
                .read_addr2(instr[24:20]),
                .write_addr(instr[11:7]),
                .write_enable(reg_write),
                .write_data(rf_write_data),
                .read_data1(src1),
                .read_data2(pre_src2)
        );

        extend immExtend(
                .instruction(instr[31:7]),
                .sel(Imm_src),
                .out(imm_ext)
        );

        mux2to1 ALUSrc2Mux(
                .in0(pre_src2),
                .in1(imm_ext),
                .sel(ALU_src),
                .out(src2)
        );

        ALU mainALU(
                .a(src1),
                .b(src2),
                .sel(ALU_ctrl),
                .out(ALU_res),
                .sign(ALU_sign),
                .zero(Zero)
        );

        adder PCAdd(
                .a(PC_out),
                .b(imm_ext),
                .s(PC_tar),
                .c(co2)
        );

        data_mem_unit data_mem(
                .clk(clk),
                .rst(rst),
                .addr_in(ALU_res),
                .write_enable(mem_wr),
                .write_data(pre_src2),
                .read_data(Mem_read_data)
        );

        mux4to1 RegFileWDMux(
                .in0(ALU_res),
                .in1(Mem_read_data),
                .in2(PC_plus4),
                .in3(imm_ext),
                .sel(res_src),
                .out(rf_write_data));

        assign op = instr[6:0];
        assign funct3 = instr[14:12];
        assign funct7 = instr[31:25];

endmodule