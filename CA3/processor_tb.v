`timescale 1ns / 1ns

module processor_tb;

    reg clk;
    reg rst;

    processor cpu (
        .clk(clk),
        .rst(rst)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        #20;
        rst = 0;

        #2000;

        $display("Final sum at memory[30] = %d (binary: %b)", 
            cpu.dp.mem.mem[30], cpu.dp.mem.mem[30]);

        $stop;
    end

endmodule