module register (
    input wire clk,
    input wire rst,
    input wire en,
    input wire [31:0] d,
    output reg [31:0] q
);

    always @(posedge clk, posedge rst) begin
        if (rst) begin
            q <= 32'b0;
        end
        else if (en) begin
            q <= d;
        end
    end

endmodule