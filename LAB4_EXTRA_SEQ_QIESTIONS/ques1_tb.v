module ques1_tb;
reg clk,reset;
wire [3:0] q;

    ques1 uut(
        .reset(reset),
        .clk(clk),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;#10;
        $monitor("%b",q);
        reset = 0;
        #200;
        $finish;
        #20;
    end


endmodule