module instr_mem_unit(
        input [31:0] addr_in,
        output [31:0] instr_out
);

        wire [31:0] mem_address;
        reg [31:0] instr_mem_array [0:16384];
        
        initial
        begin
                $readmemb("instructions.txt", instr_mem_array);
        end

        assign mem_address = {2'b0, addr_in[31:2]};
        assign instr_out = instr_mem_array[mem_address];
        
endmodule