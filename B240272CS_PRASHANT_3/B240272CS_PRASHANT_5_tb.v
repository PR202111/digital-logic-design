module B240272CS_PRASHANT_5_tb;

    reg clk, rst_n;
    wire [3:0] q;
    

    
    B240272CS_PRASHANT_5 uut(
        .clk(clk),
        .rst_n(rst_n),
        .q(q)
    );

    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end


    initial begin
        
        rst_n = 0;#10;rst_n = 1;

        $display("Time | john ");
        $display("%4t | %b  ",$time, q);

        
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        #10;$display("%4t | %b  ",$time, q);
        $finish;
    end

endmodule
