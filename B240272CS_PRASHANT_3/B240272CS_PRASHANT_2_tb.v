module B240272CS_PRASHANT_2_tb;
    reg clk,d,t;
    wire d_ff, t_ff;

    B240272CS_PRASHANT_2 uut(
        .clk(clk),
        .d(d),
        .t(t),
        .d_ff(d_ff),
        .t_ff(t_ff)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end

    initial begin
        d = 0;t = 0;#10;
        $display("d_ff  D -> %b, Q -> %b |t_ff  t -> %b, Q -> %b",d,d_ff,t,t_ff);
        d = 1;t = 1;#10;
        $display("d_ff  D -> %b, Q -> %b |t_ff  t -> %b, Q -> %b",d,d_ff,t,t_ff);
        $finish;
        #20;
    end
endmodule
