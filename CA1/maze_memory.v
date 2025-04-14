module maze_memory (
    input wire clk,
    input wire [3:0] x,
    input wire [3:0] y,
    input wire wr,
    input wire rd,
    input wire d_in,
    output wire d_out
);

    reg [0:15] memory [0:15];

    always @(posedge clk)
    begin
        if (wr)
        begin
            memory[x][y] <= d_in;
        end
    end

    assign d_out = (rd) ? memory[x][y] : 1'bz;

    initial
    begin
        $readmemb("maze.txt", memory);
    end

endmodule