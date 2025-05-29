module register (
    input wire clk,
    input wire rst,
    input wire en,
    input wire [7:0] d,
    output reg [7:0] q
);

    always @(posedge clk, posedge rst) begin
        if (rst) begin
            q <= 8'b00000000;
        end
        else if (en) begin
            q <= d;
        end
    end

endmodule