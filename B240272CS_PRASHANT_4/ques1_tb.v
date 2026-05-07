module ques1_tb;
    reg reset,clk;
    wire [3:0] q;

    ques1 uut(
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;#10
        reset = 0;
        #200;
        $finish;
        #20;
    end

    initial $monitor("%d",q);

endmodule