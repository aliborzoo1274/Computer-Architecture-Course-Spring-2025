module stack (
    input clk, rst, push, pop,
    input [7:0] d_in,
    output [7:0] d_out
);

    reg [7:0] stack [0:31];
    reg [4:0] sp;
    reg empty, full;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sp <= 5'b00000;
            empty <= 1;
            full <= 0;
        end
        else begin
            if (push && !full) begin
                stack[sp] <= d_in;
                sp <= sp + 5'b00001;
            end
            else if (pop && !empty) begin
                sp <= sp - 5'b00001;
            end
            empty <= (sp == 5'b00000);
            full <= (sp == 5'b11111);
        end
    end
    
    assign d_out = stack[sp - 5'b00001];

endmodule