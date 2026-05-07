module t_ff(
    input clk,
    input reset,
    input T,
    output reg q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else if (T)
            q <= ~q;
    end
endmodule

module counter_mod12_tff(
    input clk,
    input reset,
    output [3:0] q
);
    wire [3:0] T;
    wire [3:0] q_wire;

    assign T[0] = 1;              
    assign T[1] = q_wire[0];     
    assign T[2] = q_wire[1] & q_wire[0];
    assign T[3] = q_wire[2] & q_wire[1] & q_wire[0];

    t_ff f0(clk, reset, T[0], q_wire[0]);
    t_ff f1(clk, reset, T[1], q_wire[1]);
    t_ff f2(clk, reset, T[2], q_wire[2]);
    t_ff f3(clk, reset, T[3], q_wire[3]);

    assign q = (q_wire == 4'd12) ? 4'b0000 : q_wire;
endmodule

module ques1(
    input clk,
    input reset,
    output [3:0] q
);
    counter_mod12_tff f01(.clk(clk),.reset(reset),.q(q));
endmodule
