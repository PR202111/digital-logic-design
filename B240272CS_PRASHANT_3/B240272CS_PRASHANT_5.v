module ring_shift_reg(
    input clk,
    input rst_n,         
    input feedback_bit,   
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 4'b1000;                  
        else
            q <= {q[2:0], feedback_bit};   
    end
endmodule


module B240272CS_PRASHANT_5(
    input clk,
    input rst_n,        
    output [3:0] q
);
    wire [3:0] ring_q;
    ring_shift_reg c03(clk,rst_n,~ring_q[3],ring_q);

    assign q = ring_q;
endmodule

