module memory (
    input wire clk,
    input wire mem_wr,
    input wire [7:0] addr,
    input wire [7:0] data_in,
    output reg [7:0] data_out
);

    reg [7:0] mem [0:31];

    initial begin
        $readmemb("mem_data.txt", mem);
    end

    always @(addr) begin
        data_out = mem[addr];
    end

    always @(posedge clk) begin
        if (mem_wr) begin
            mem[addr] <= data_in;
        end
    end

endmodule