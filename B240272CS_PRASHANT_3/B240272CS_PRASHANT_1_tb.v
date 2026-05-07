module B240272CS_PRASHANT_1_tb;
    reg clk, set, reset, d, t,J,K;
    wire sr_ff, jk_ff, d_ff, t_ff;

    B240272CS_PRASHANT_1 uut(
        .clk(clk),
        .set(set),
        .reset(reset),
        .J(J),
        .K(K),
        .d(d),
        .t(t),
        .sr_ff(sr_ff),
        .jk_ff(jk_ff),
        .d_ff(d_ff),
        .t_ff(t_ff)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end

    initial begin
        // Assuming 0 to be the initial value of Q
        //SR
        $display("SR _ FF");
        set = 1; reset = 0; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, set, reset, sr_ff);
        set = 0; reset = 1; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, set, reset, sr_ff);
        set = 0; reset = 0; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, set, reset, sr_ff);
        set = 1; reset = 1; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, set, reset, sr_ff);

        //JK
        $display("JK _ FF");
        J = 0; K = 0; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, J, K, jk_ff);
        J = 1; K = 0; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, J, K, jk_ff);
        J = 0; K = 1; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, J, K, jk_ff);
        J = 1; K = 1; #10;
        $display("%4t | %b  | %b  | %b | %b", $time, clk, J, K, jk_ff);

        //D
        $display("D _ FF");
        d = 1; #10;
        $display("%4t | %b  | %b", $time, clk, d_ff);
        d = 0; #10;
        $display("%4t | %b  | %b", $time, clk, d_ff);

        //T
        $display("T _ FF");
        t = 1; #40;
        $display("%4t | %b  | %b", $time, clk, t_ff);

        $finish;
    end
endmodule
