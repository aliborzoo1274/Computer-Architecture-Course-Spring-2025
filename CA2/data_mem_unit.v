module data_mem_unit(
        input clk,
        input rst,
        input [31:0] addr_in,
        input write_enable,
        input [31:0] write_data,
        output [31:0] read_data
);

        integer idx;
        wire [31:0] mem_address;

        reg [31:0] mem_array [0:16384];

        initial
        begin
                $readmemb("data.txt", mem_array);
        end

        assign mem_address = {2'b0, addr_in[31:2]};

        always @(posedge clk, posedge rst)
        begin
                if (write_enable)
                        mem_array[mem_address] <= write_data;
        end
        
        assign read_data = mem_array[mem_address];

endmodule