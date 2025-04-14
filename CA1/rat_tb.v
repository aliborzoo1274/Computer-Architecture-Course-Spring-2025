`timescale 1ns/1ns

module rat_tb;

    reg clk;
    reg rst;
    reg start;
    reg run;
    reg maze_d_out;

    wire [1:0] move;
    wire [3:0] maze_x;
    wire [3:0] maze_y;
    wire maze_wr;
    wire maze_rd;
    wire maze_d_in;
    wire done;
    wire fail;

    intelligent_rat uut (
        .clk           (clk),
        .rst           (rst),
        .start         (start),
        .run           (run),
        .maze_d_out    (maze_d_out),
        .move          (move),
        .maze_x        (maze_x),
        .maze_y        (maze_y),
        .maze_wr       (maze_wr),
        .maze_rd       (maze_rd),
        .maze_d_in     (maze_d_in),
        .done          (done),
        .fail          (fail)
    );

    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1;
        #15
        rst = 0;
        start = 1;
        maze_d_out = 0;
        #50
        run = 1;
        #30
        $stop;
    end

endmodule