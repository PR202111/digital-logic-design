module ques2 (
    input reset,
    input clk,
    input in,
    output detected
);
    
endmodule

module sequence (
    input reset,
    input clk,
    input in,
    output reg detected
);
    wire [1:0] curr_state;
    reg [1:0] nxt_state;
    d_ff f01(.reset(reset),.clk(clk),.d(nxt_state),.q(curr_state));
always @(*) begin
    case(curr_state)
        2'b00: nxt_state = in ? 2'b01 : 2'b00;
        2'b01: nxt_state = in ? 2'b10 : 2'b00;
        2'b10: nxt_state = in ? 2'b10 : 2'b11;
        2'b11: nxt_state = in ? 2'b01 : 2'b00;
        default: nxt_state = 2'b00;
    endcase
end

always @(*) begin
    detected = (curr_state == 2'b11); // Moore-style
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