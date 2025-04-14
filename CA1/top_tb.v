`timescale 1ns/1ns

module top_tb;

    reg         clk;
    reg         rst;
    reg         start;
    reg         run;
    wire        done;
    wire        fail;
    wire [1:0]  move;

    top_module uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .run(run),
        .done(done),
        .fail(fail),
        .move(move)
    );

    initial
    begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial
    begin
        rst   = 1'b1;
        start = 1'b0;
        run   = 1'b0;
        #20;
        rst = 1'b0;
        #10;
        start = 1'b1;
        #10;
        start = 1'b0;
        wait(done || fail);
        #10;
        run = 1'b1;
        #50;
        run = 1'b0;
        #50;
        $stop;
    end

endmodule