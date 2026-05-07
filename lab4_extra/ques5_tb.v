module ques5_tb;
    reg reset,clk,in;
    wire detected;

    ques5 uut(
        .reset(reset),
        .clk(clk),
        .in(in),
        .detected(detected)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        #10;
        reset = 0;
       //$display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 1;#10;
      //  $display("%b %b",in,detected);
        in = 1;#10;
      //  $display("%b %b",in,detected);
        in = 0;#10;
      //  $display("%b %b",in,detected);
        in = 0;#10;
      //  $display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 1;#10;
       // $display("%b %b",in,detected);
        in = 0;#10;
      //  $display("%b %b",in,detected);
        in = 0;#10;
       // $display("%b %b",in,detected);
        $finish;#20;

    end
    always @(posedge clk)
    $display("Time=%0t, in=%b, detected=%b", $time, in, detected);


endmodule