module B240272CS_PRASHANT_3_tb;

    reg clk, load, serial_in;
    reg [3:0] parallel_in;
    wire siso_out, piso_out;
    wire [3:0] sipo_out, pipo_out;

    
    B240272CS_PRASHANT_3 uut(
        .clk(clk),
        .load(load),
        .serial_in(serial_in),
        .parallel_in(parallel_in),
        .serial_siso(siso_out),
        .parallel_sipo(sipo_out),
        .parallel_pipo(pipo_out),
        .serial_piso(piso_out)
    );

    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end


    initial begin
        
        serial_in = 0; parallel_in = 4'b0000; load = 0;
        #10;

        $display("Time | SI | SISO | SIPO  | PIPO  | Load | ParallelIn | PISO");
        $monitor("%4t | %b  |  %b   | %b   | %b   |  %b  |   %b      | %b",
                 $time, serial_in, siso_out, sipo_out, pipo_out, load, parallel_in, piso_out);

        
        serial_in = 1; #10;
        serial_in = 0; #10;
        serial_in = 1; #10;
        serial_in = 1; #10;

        parallel_in = 4'b1010; #10;
        parallel_in = 4'b0101; #10;

       
        load = 1; parallel_in = 4'b1010; #10; 
        load = 0; #10;                

        $finish;
    end

endmodule
