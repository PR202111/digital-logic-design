module B240272CS_PRASHANT_4_tb;

    reg clk, rst_n, en;
    reg [1:0] mode;
    reg [3:0] parallel_in;
    wire [3:0] q;

    B240272CS_PRASHANT_4 uut(
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .mode(mode),
        .parallel_in(parallel_in),
        .q(q)
    );


    
    initial clk = 0;
    always #5 clk = ~clk;


    initial begin
        
        rst_n = 0;en = 0;mode = 2'b00;parallel_in=4'b0000;
        #10;rst_n = 1;

        $display("Time | EN | MODE | PAR_IN | Q");
        $monitor("%4t |  %b  |  %b   |  %b   | %b", 
                    $time, en, mode, parallel_in, q);
        
        en = 1;mode=2'b11;parallel_in=4'b1011;#10;
        parallel_in = 4'b0101;#10;

        mode = 2'b01;#10;#10;#10;

        mode = 2'b00; #10;#10;#10;
        $finish;
    end

endmodule
