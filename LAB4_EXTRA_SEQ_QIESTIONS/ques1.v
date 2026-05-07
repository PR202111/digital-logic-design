module ques1(
    input reset,
    input clk,
    output [3:0] q
    );

    counter c01 (.reset(reset),.clk(clk),.q(q));


endmodule


module counter(
    input reset,
    input clk,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if(reset) q <= 4'b0000;
        else begin
            // if(q == 4'b1111) q <= 4'b0000;
            // else q <= q + 1;
            q <= q + 1;
        end
    end



endmodule