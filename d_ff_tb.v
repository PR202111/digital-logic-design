`timescale 1ns/1ps

module shift_reg_tb;

    reg clk, serial_in;
    wire serial_out;

    // Instantiate DUT (Device Under Test)
    shift_reg uut (
        .clk(clk),
        .serial_in(serial_in),
        .serial_out(serial_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;   // 10ns clock period
    end

    // Stimulus
    initial begin
        $display("Time | clk | SI | Q_out");
        $monitor("%4t |  %b  | %b  |  %b", 
                  $time, clk, serial_in, serial_out);

        // Apply serial input sequence "1011"
        serial_in = 0; #10;   // initial
        serial_in = 1; #10;   // first bit
        serial_in = 0; #10;   // second bit
        serial_in = 1; #10;   // third bit
        serial_in = 1; #10;   // fourth bit

        // Keep shifting with zeros
        serial_in = 0; #40;

        $finish;
    end

endmodule
