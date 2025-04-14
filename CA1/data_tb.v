`timescale 1ns/1ns

module data_tb;

    reg clk;
    reg rst;
    reg show_path;
    reg mem_d_out;

    reg [1:0] stack_mem [0:255];
    reg [1:0] direction_in;
    reg pos_update_en;
    reg push_stack;
    reg pop_stack;
    reg write_wall;
    reg remove_wall;

    wire [1:0] move;
    wire finish_show;
    wire blocked;
    wire at_destination;
    wire  [7:0] sp;
    wire x;
    wire y;
    wire mem_wr;
    wire mem_rd;
    wire mem_d_in;

    datapath uut (
        .clk           (clk),
        .rst           (rst),
        .direction_in  (direction_in),
        .pos_update_en (pos_update_en),
        .push_stack    (push_stack),
        .pop_stack     (pop_stack),
        .write_wall    (write_wall),
        .remove_wall   (remove_wall),
        .show_path  (show_path),
        .x             (x),
        .y             (y),
        .mem_wr        (mem_wr),
        .mem_rd        (mem_rd),
        .mem_d_in      (mem_d_in),
        .mem_d_out     (mem_d_out),
        .move          (move),
        .sp            (sp),
        .blocked       (blocked),
        .at_destination(at_destination),
        .finish_show   (finish_show)
    );

    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial
    begin
        rst = 1;
        show_path = 0;
        #15
        rst = 0;
        direction_in = 2'b11;
        #15
        direction_in = 2'b10;
        pos_update_en = 1'b1;
        push_stack = 1'b1;
        #15
        direction_in = 2'b01;
        pos_update_en = 1'b0;
        push_stack = 1'b0;
        #15
        direction_in = 2'b00;
        pos_update_en = 1'b1;
        push_stack = 1'b1;
        #15
        push_stack = 1'b0;
        show_path = 1'b1;
        #50

        $stop;
    end

endmodule