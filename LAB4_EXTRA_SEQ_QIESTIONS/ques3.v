module ques3(
    input reset,
    input clk,
    output reg [3:0] q
);
    // 00 -> 5, 01 -> 10, 10 -> 13,11 -> 14
    wire [1:0] curr_state;
    reg [1:0] nxt_state;
    d_ff f01 (.reset(reset),.clk(clk),.d(nxt_state),.q(curr_state));
    always @(*) begin
        case (curr_state) 
            2'b00: begin
                nxt_state = 2'b01;
                q = 4'd5;
            end
            2'b01: begin
                nxt_state = 2'b10;
                q = 4'd10;
            end
            2'b10: begin
                nxt_state = 2'b11;
                q = 4'd13;
            end
            2'b11: begin
                nxt_state = 2'b00;
                q = 4'd14;
            end
            default: begin
                nxt_state = 2'b00;
                q = 4'd0;
            end
        endcase
    end


endmodule


module d_ff (
    input reset,
    input clk,
    input [1:0] d,
    output reg [1:0] q
);
    always @(posedge clk) begin
        if(reset) q <= 2'b00;
        else q <= d;
    end
    
endmodule