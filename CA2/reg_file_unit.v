module reg_file_unit(
        input clk,
        input rst,
        input [4:0] read_addr1,
        input [4:0] read_addr2,
        input [4:0] write_addr,
        input write_enable,
        input [31:0] write_data,
        output [31:0] read_data1,
        output [31:0] read_data2
);

        integer idx;
        reg [31:0] reg_array [0:31];

        initial
        begin
                reg_array[0] <= 32'b0;
        end

        always @(posedge clk, posedge rst)
        begin
                if (rst)
                begin
                        for (idx = 0; idx < 32; idx = idx + 1)
                                reg_array[idx] <= 32'b0;
                end
                else if (write_enable && write_addr != 5'b0)
                        reg_array[write_addr] <= write_data;
        end

        assign read_data1 = reg_array[read_addr1];
        assign read_data2 = reg_array[read_addr2];

endmodule