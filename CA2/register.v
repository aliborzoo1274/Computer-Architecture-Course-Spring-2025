module register(
        input clk,
        input rst,
        input [31:0] in,
        output [31:0] out
);

        reg [31:0] data;
        
        always @(posedge clk, posedge rst)
        begin 
                if (rst)
                        data = 32'b0;
                else
                        data = in;
        end

        assign out = data;

endmodule