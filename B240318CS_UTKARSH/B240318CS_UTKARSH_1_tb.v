module B240318CS_UTKARSH_1_tb;
    reg s, r, d, j, k, t, clk;
    wire q_sr, q_d, q_jk, q_t;

    sr_flip_flop u1(s, r, clk, q_sr);
    d_flip_flop u2(d, clk, q_d);
    jk_flip_flop u3(j, k, clk, q_jk);
    t_flip_flop u4(t, clk, q_t);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer i;

    initial begin
        $display("Testing SR Flip-Flop");
        for (i=0; i<4; i=i+1) begin
            {s,r} = i;
            #10 $display("Time=%0t | S=%b R=%b -> Q_SR=%b", $time, s, r, q_sr);
        end

        $display("\nTesting D Flip-Flop");
        for (i=0; i<2; i=i+1) begin
            d = i;
            #10 $display("Time=%0t | D=%b -> Q_D=%b", $time, d, q_d);
        end

        $display("\nTesting JK Flip-Flop");
        for (i=0; i<4; i=i+1) begin
            {j,k} = i;
            #10 $display("Time=%0t | J=%b K=%b -> Q_JK=%b", $time, j, k, q_jk);
        end
		  
		  q_t = 1'b0;
        $display("\nTesting T Flip-Flop");
        for (i=0; i<2; i=i+1) begin
            t = i;
            #10 $display("Time=%0t | T=%b -> Q_T=%b", $time, t, q_t);
        end

        #20 $stop;
    end
endmodule
