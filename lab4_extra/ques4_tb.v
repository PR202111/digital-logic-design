module ques4_tb;
reg reset,clk;
wire[3:0] q;

    ques4 uut(
        .reset(reset),
        .clk(clk),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        #10;
        reset = 0;
        $monitor("%b",q);
        #240;
        $finish;
        #20;
    end
    
endmodule