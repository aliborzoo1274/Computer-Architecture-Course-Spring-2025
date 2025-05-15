`timescale 1ns/1ns

module RISCV_TB();
    reg clk, rst;

    RISCV riscv(clk, rst);

    always #5 clk <= ~clk;

    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #10 rst = 1'b0;

        #2000;
        $display("Time: %0t | x1: %h | x6: %h | x7: %h | x8: %h | x9: %h | x10: %h | x11: %h", 
                $time, 
                riscv.dp.reg_file.reg_array[1], 
                riscv.dp.reg_file.reg_array[6], 
                riscv.dp.reg_file.reg_array[7], 
                riscv.dp.reg_file.reg_array[8], 
                riscv.dp.reg_file.reg_array[9], 
                riscv.dp.reg_file.reg_array[10], 
                riscv.dp.reg_file.reg_array[11]);

        #100 $stop;
    end

endmodule