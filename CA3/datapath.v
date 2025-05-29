module datapath (
    input clk, rst,
    input PC_wr, PC_wr_con, PC_src,
    input IorD, mem_wr, IR_wr,
    input [2:0] ALU_op,
    input ALU_src_a, ALU_src_b,
    input push, push_sel, pop,
    input en_a, en_b,
    output [2:0] opcode
);

    wire PC_en;
    wire [7:0] PC_in;
    wire [7:0] PC_out;
    wire [7:0] IR_out;
    wire [7:0] mem_addr_in;
    wire [7:0] stack_out;
    wire [7:0] mem_out;
    wire [7:0] address;
    wire [7:0] reg_a_out;
    wire [7:0] reg_b_out;
    wire [7:0] ALU_in0;
    wire [7:0] ALU_in1;
    wire [7:0] ALU_out;
    wire [7:0] ALU_res;
    wire [7:0] stack_in;

    register PC (
        .clk(clk),
        .rst(rst),
        .en(PC_en),
        .d(PC_in),
        .q(PC_out)
    );

    mux2to1 m1 (
        .in0(PC_out),
        .in1(address),
        .sel(IorD),
        .out(mem_addr_in)
    );

    memory mem (
        .clk(clk),
        .mem_wr(mem_wr),
        .addr(mem_addr_in),
        .data_in(stack_out),
        .data_out(mem_out)
    );

    register IR (
        .clk(clk),
        .rst(rst),
        .en(IR_wr),
        .d(mem_out),
        .q(IR_out)
    );

    mux2to1 m2 (
        .in0(PC_out),
        .in1(reg_a_out),
        .sel(ALU_src_a),
        .out(ALU_in0)
    );

    mux2to1 m3 (
        .in0(8'b00000001),
        .in1(reg_b_out),
        .sel(ALU_src_b),
        .out(ALU_in1)
    );

    alu ALU (
        .a(ALU_in0),
        .b(ALU_in1),
        .control(ALU_op),
        .result(ALU_out)
    );

    register alu_out (
        .clk(clk),
        .rst(rst),
        .en(1'b1),
        .d(ALU_out),
        .q(ALU_res)
    );

    mux2to1 m4 (
        .in0(ALU_out),
        .in1(address),
        .sel(PC_src),
        .out(PC_in)
    );

    stack stack (
        .clk(clk),
        .rst(rst),
        .push(push),
        .pop(pop),
        .d_in(stack_in),
        .d_out(stack_out)
    );

    register a (
        .clk(clk),
        .rst(rst),
        .en(en_a),
        .d(stack_out),
        .q(reg_a_out)
    );

    register b (
        .clk(clk),
        .rst(rst),
        .en(en_b),
        .d(stack_out),
        .q(reg_b_out)
    );

    mux2to1 m5 (
        .in0(mem_out),
        .in1(ALU_res),
        .sel(push_sel),
        .out(stack_in)
    );

    assign opcode = IR_out[7:5];
    assign address = {3'b000, IR_out[4:0]};
    assign PC_en = PC_wr | (PC_wr_con & (~|stack_out));

endmodule