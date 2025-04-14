module datapath (
    input  wire        clk,
    input  wire        rst,

    // Control signals from the controller

    input  wire [1:0]  direction_in,
    input  wire        pos_update_en,
    input  wire        push_stack,
    input  wire        pop_stack,
    input  wire        write_wall,
    input  wire        remove_wall,
    input  wire        show_path,

    // Maze interface

    output reg  [3:0]  x,
    output reg  [3:0]  y,
    output wire        mem_wr,
    output wire        mem_rd,
    output reg         mem_d_in,
    input  wire        mem_d_out,

    // Status outputs

    output reg  [1:0]  move,
    output reg  [7:0]  sp,
    output reg         blocked,
    output wire        at_destination,
    output reg         finish_show
);

    reg [3:0] pos_x, pos_y;
    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            pos_x <= 4'd0;
            pos_y <= 4'd0;
        end
        else if (pos_update_en)
        begin
            case (direction_in)
                2'b11: pos_x <= pos_x - 1;
                2'b10: pos_y <= pos_y + 1;
                2'b01: pos_y <= pos_y - 1;
                2'b00: pos_x <= pos_x + 1;
            endcase
        end
    end

    always @(*)
    begin
        x = pos_x;
        y = pos_y;
        case (direction_in)
            2'b11:
            begin
                if (x > 0)
                begin
                    x = x - 1;
                    blocked = mem_d_out;
                end
                else blocked = 1'b1;
            end
            2'b10:
            begin
                if (y < 15)
                begin
                    y = y + 1;
                    blocked = mem_d_out;
                end
                else blocked = 1'b1;
            end
            2'b01:
            begin
                if (y > 0)
                begin
                    y = y - 1;
                    blocked = mem_d_out;
                end
                else blocked = 1'b1;
            end
            2'b00:
            begin
                if (x < 15)
                begin
                    x = x + 1;
                    blocked = mem_d_out;
                end
                else blocked = 1'b1;
            end
        endcase
        x = pos_x;
        y = pos_y;
    end

    assign at_destination = ((pos_x == 4'd15) && (pos_y == 4'd15));

    reg [1:0] stack_mem [0:255];

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            sp <= 8'd0;
        end
        else
        begin
            if (push_stack)
            begin
                stack_mem[sp] <= direction_in;
                sp <= sp + 1;
            end
            else if (pop_stack && sp > 0)
            begin
                sp <= sp - 1;
            end
        end
    end

    wire [1:0] popped_dir = stack_mem[sp - 1];

    assign mem_wr = write_wall || remove_wall;
    assign mem_rd = 1'b1;

    always @(*)
    begin
        if (remove_wall)
        begin
            mem_d_in = 1'b0;
            case (popped_dir)
                2'b11: x = x + 1;
                2'b10: y = y - 1;
                2'b01: y = y + 1;
                2'b00: x = x - 1;
            endcase
        end
        else if (write_wall)
        begin
            mem_d_in = 1'b1;
        end
    end

    reg [7:0] index;
    reg showing;

    always @(posedge clk)
    begin
        if (show_path && !showing)
        begin
            index   <= 0;
            showing <= 1;
            finish_show <= 0;

            pos_x <= 0;
            pos_y <= 0;
            x     <= 0;
            y     <= 0;
        end
        else if (showing)
        begin
            if (index < sp)
            begin
                move  <= stack_mem[index];
                index <= index + 1;
            end
            else
            begin
                finish_show <= 1;
                showing <= 0;
            end
        end
        else if (!show_path)
        begin
            move        <= 2'bzz;
            finish_show <= 0;
            showing     <= 0;
        end
    end
endmodule