module top_module (
    input  wire clk,
    input  wire rst,
    input  wire start,
    input  wire run,
    output wire done,
    output wire fail,
    output wire [1:0] move
);

    wire [3:0] maze_x, maze_y;
    wire       maze_wr, maze_rd, maze_d_in, maze_d_out;

    intelligent_rat rat (
        .clk        (clk),
        .rst        (rst),
        .start      (start),
        .run        (run),
        .maze_x     (maze_x),
        .maze_y     (maze_y),
        .maze_wr    (maze_wr),
        .maze_rd    (maze_rd),
        .maze_d_in  (maze_d_in),
        .maze_d_out (maze_d_out),
        .done       (done),
        .fail       (fail),
        .move       (move)
    );

    maze_memory mem (
        .clk    (clk),
        .x      (maze_x),
        .y      (maze_y),
        .wr     (maze_wr),
        .rd     (maze_rd),
        .d_in   (maze_d_in),
        .d_out  (maze_d_out)
    );

endmodule