module processor (
    input clk, rst
);

    wire PC_wr, PC_wr_con, PC_src;
    wire IorD, mem_wr, IR_wr;
    wire [2:0] ALU_op;
    wire ALU_src_a, ALU_src_b;
    wire push, push_sel, pop;
    wire en_a, en_b;
    wire [2:0] opcode;

    datapath dp (
        .clk(clk),
        .rst(rst),
        .PC_wr(PC_wr),
        .PC_wr_con(PC_wr_con),
        .PC_src(PC_src),
        .IorD(IorD),
        .mem_wr(mem_wr),
        .IR_wr(IR_wr),
        .ALU_op(ALU_op),
        .ALU_src_a(ALU_src_a),
        .ALU_src_b(ALU_src_b),
        .push(push),
        .push_sel(push_sel),
        .pop(pop),
        .en_a(en_a),
        .en_b(en_b),
        .opcode(opcode)
    );

    controller ctrl (
        .clk(clk),
        .rst(rst),
        .opcode(opcode),
        .PC_wr(PC_wr),
        .PC_wr_con(PC_wr_con),
        .PC_src(PC_src),
        .IorD(IorD),
        .mem_wr(mem_wr),
        .IR_wr(IR_wr),
        .ALU_op(ALU_op),
        .ALU_src_a(ALU_src_a),
        .ALU_src_b(ALU_src_b),
        .push(push),
        .push_sel(push_sel),
        .pop(pop),
        .en_a(en_a),
        .en_b(en_b)
    );

endmodule