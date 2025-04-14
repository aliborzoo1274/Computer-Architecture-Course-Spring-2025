module intelligent_rat (
    input  wire clk,
    input  wire rst,
    input  wire start,
    input  wire run,

    // Maze memory interface

    output wire [3:0] maze_x,
    output wire [3:0] maze_y,
    output wire       maze_wr,
    output wire       maze_rd,
    output wire       maze_d_in,
    input  wire       maze_d_out,

    // Final outputs

    output wire done,
    output wire fail,
    output wire [1:0] move
);

    wire [1:0] direction;
    wire       pos_update_en, push_stack, pop_stack;
    wire       write_wall, remove_wall, show_path;
    wire [7:0] stack_ptr;
    wire       blocked, at_destination, finish_show;

    datapath dp (
        .clk           (clk),
        .rst           (rst),
        .direction_in  (direction),
        .pos_update_en (pos_update_en),
        .push_stack    (push_stack),
        .pop_stack     (pop_stack),
        .write_wall    (write_wall),
        .remove_wall   (remove_wall),
        .show_path  (show_path),
        .x             (maze_x),
        .y             (maze_y),
        .mem_wr        (maze_wr),
        .mem_rd        (maze_rd),
        .mem_d_in      (maze_d_in),
        .mem_d_out     (maze_d_out),
        .move          (move),
        .sp            (stack_ptr),
        .blocked       (blocked),
        .at_destination(at_destination),
        .finish_show   (finish_show)
    );

    controller ctrl (
        .clk          (clk),
        .rst          (rst),
        .start        (start),
        .run          (run),
        .blocked      (blocked),
        .at_destination (at_destination),
        .finish_show  (finish_show),
        .stack_ptr    (stack_ptr),
        .direction_out(direction),
        .pos_update_en(pos_update_en),
        .push_stack   (push_stack),
        .pop_stack    (pop_stack),
        .write_wall   (write_wall),
        .remove_wall  (remove_wall),
        .show_path (show_path),
        .fail         (fail),
        .done         (done)
    );

endmodule