module ques3_tb;
    reg reset,clk;
    wire [3:0] q;

    ques3 uut(
        .reset(reset),
        .clk(clk),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;#10;
        reset = 0;
        #100;
        $finish;
        #20;
    end

    initial $monitor("%d",q);
endmodule
