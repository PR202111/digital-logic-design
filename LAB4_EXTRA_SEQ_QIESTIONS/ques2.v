module ques2 (
    input reset,
    input clk,
    output [15:0] q
);
    fibonnaci m01(.reset(reset),.clk(clk),.q(q));
endmodule


module fibonnaci (
    input reset,
    input clk,
    output reg [15:0] q
);
    reg [15:0] a0,a1;

    always @(posedge clk) begin
        if(reset) begin
            a0 <= 16'd0;
            a1 <= 16'd1;
        end
        else begin
            q <= a0;
            a0 <= a1;
            a1 <= a0 + a1;
        end
    end
    
endmodule