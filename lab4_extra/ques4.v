module ques4(
    input reset,
    input clk,
    output [3:0] q
);

//jcounter c01 (.reset(reset),.clk(clk),.q(q));
d_ff f01(.reset(reset),.clk(clk),.d(~q[3]),.q(q[0]));
d_ff f03(.reset(reset),.clk(clk),.d(q[0]),.q(q[1]));
d_ff f02(.reset(reset),.clk(clk),.d(q[1]),.q(q[2]));
d_ff f04(.reset(reset),.clk(clk),.d(q[2]),.q(q[3]));

endmodule


// module jcounter(
//     input reset,
//     input clk,
//     output reg [3:0] q
// );
//     always @(posedge clk) begin
//         if(reset) q <= 4'b0000;
//         else begin
//             q <= {q[2:0],~q[3]};
//         end
//     end

// endmodule

module d_ff(
    input reset,
    input clk,
    input d,
    output reg q
    );

    always @(posedge clk) begin
        if(reset) q <= 1'b0;
        else q <= d;
    end

endmodule