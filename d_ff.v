// 1-bit D Flip-Flop
module d_ff(input clk, input d, output reg q);
    always @(posedge clk) begin
        q <= d;
    end
endmodule

// 4-bit Shift Register
module shift_reg(
    input clk,
    input serial_in,
    output serial_out
);
    wire q0, q1, q2, q3;

    d_ff ff0(clk, serial_in, q0); // first flip-flop gets serial input
    d_ff ff1(clk, q0, q1);        // next takes output of previous
    d_ff ff2(clk, q1, q2);
    d_ff ff3(clk, q2, q3);        // last gives serial output

    assign serial_out = q3;
endmodule
