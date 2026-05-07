module ques2_tb;
    reg reset,clk;
    wire [15:0] q;

    ques2 uut(
        .reset(reset),
        .clk(clk),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        #12;          // hold reset for more than 1 cycle
        reset = 0;
        #200;         // run simulation for some cycles
        $finish;
    end

    initial $monitor("time=%0t q= %d", $time, q);


endmodule