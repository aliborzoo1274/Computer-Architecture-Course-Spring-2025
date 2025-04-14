module controller (
    input  wire       clk,
    input  wire       rst,
    input  wire       start,
    input  wire       run,
    input  wire       blocked,
    input  wire       at_destination,
    input  wire       finish_show,
    input  wire [7:0] stack_ptr,

    // Outputs to datapath

    output reg  [1:0] direction_out,
    output reg        pos_update_en,
    output reg        push_stack,
    output reg        pop_stack,
    output reg        write_wall,
    output reg        remove_wall,
    output reg        show_path,

    // Outputs to top-level

    output reg        fail,
    output reg        done
);

    parameter S_IDLE        = 4'd0,
              S_CHECK_UP    = 4'd1,
              S_CHECK_RIGHT = 4'd2,
              S_CHECK_LEFT  = 4'd3,
              S_CHECK_DOWN  = 4'd4,
              S_WAIT_UP     = 4'd5,
              S_WAIT_RIGHT  = 4'd6,
              S_WAIT_LEFT   = 4'd7,
              S_WAIT_DOWN   = 4'd8,
              S_MOVE        = 4'd9,
              S_BACKTRACK   = 4'd10,
              S_DONE        = 4'd11,
              S_FAIL        = 4'd12,
              S_RUN         = 4'd13;

    reg [3:0] current_state, next_state;

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            current_state <= S_IDLE;
        end
        else
        begin
            current_state <= next_state;
        end
    end

    always @(*)
    begin
        case (current_state)
            S_IDLE:        next_state = (start)   ? S_CHECK_UP    : S_IDLE;
            S_CHECK_UP:    next_state = S_WAIT_UP;
            S_CHECK_RIGHT: next_state = S_WAIT_RIGHT;
            S_CHECK_LEFT:  next_state = S_WAIT_LEFT;
            S_CHECK_DOWN:  next_state = S_WAIT_DOWN;
            S_WAIT_UP:     next_state = (blocked) ? S_CHECK_RIGHT : S_MOVE;
            S_WAIT_RIGHT:  next_state = (blocked) ? S_CHECK_LEFT  : S_MOVE;
            S_WAIT_LEFT:   next_state = (blocked) ? S_CHECK_DOWN  : S_MOVE;
            S_WAIT_DOWN:
            begin
                if (blocked)
                    next_state = (stack_ptr == 0) ? S_FAIL : S_BACKTRACK;
                else
                    next_state = S_MOVE;
            end
            S_MOVE: next_state = at_destination ? S_DONE : S_CHECK_UP;
            S_BACKTRACK: next_state = S_CHECK_UP;
            S_DONE: next_state = (run) ? S_RUN : S_DONE;
            S_FAIL: next_state = S_FAIL;
            S_RUN:  next_state = (finish_show) ? S_DONE : S_RUN;
        endcase
    end

    always @(*)
    begin
        pos_update_en = 1'b0;
        push_stack    = 1'b0;
        pop_stack     = 1'b0;
        write_wall    = 1'b0;
        remove_wall   = 1'b0;
        fail          = 1'b0;
        done          = 1'b0;
        show_path     = 1'b0;

        case (current_state)
            S_CHECK_UP:    direction_out = 2'b11;
            S_CHECK_RIGHT: direction_out = 2'b10;
            S_CHECK_LEFT:  direction_out = 2'b01;
            S_CHECK_DOWN:  direction_out = 2'b00;

            S_MOVE:
            begin
                pos_update_en = 1'b1;
                push_stack    = 1'b1;
                write_wall    = 1'b1;
            end

            S_BACKTRACK:
            begin
                pop_stack   = 1'b1;
                remove_wall = 1'b1;
            end

            S_DONE: done      = 1'b1;
            S_FAIL: fail      = 1'b1;
            S_RUN:
            begin
                show_path = 1'b1;
                done      = 1'b1;
            end
        endcase
    end

endmodule