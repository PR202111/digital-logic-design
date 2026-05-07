module ques2_tb;
    reg reset, clk, in;
    wire detected;

    ques2 uut(
        .reset(reset),
        .clk(clk),
        .in(in),
        .detected(detected)
    );

    always #5 clk = ~clk;  // 10 units period

    initial begin
        clk = 0;
        reset = 1;
        in = 0;            // initialize input
        #10;
        reset = 0;

        // Apply input sequence at clock edges
        #10 in = 1;
        #10 in = 1;
        #10 in = 0;
        #10 in = 1;
        #10 in = 1;
        #10 in = 0;
        #10 in = 1;
        #10 in = 1;
        #10 in = 1;
        #10 in = 1;

        $finish;
    end

    // Monitor output at each clock edge
    always @(posedge clk) begin
        $display("Time %0t: in=%b detected=%b", $time, in, detected);
    end
endmodule
