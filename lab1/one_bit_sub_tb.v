`timescale 1ns/1ps

module one_bit_adder_tb;
    reg a,b;
    wire diff,b_out;

    one_bit_sub uut(
        .a(a),
        .b(b),
        .diff(diff),
        .b_out(b_out)
    );

    initial begin
        $display("A B | Diff B_out");
        $display("---------------");
        a=0;b=0;#10;
        $display("%b %b | %b %b",a,b,diff,b_out);
        
        a=0;b=1;#10;
        $display("%b %b | %b %b",a,b,diff,b_out);

        a=1;b=0;#10;
        $display("%b %b | %b %b",a,b,diff,b_out);

        a=1;b=1;#10;
        $display("%b %b | %b %b",a,b,diff,b_out);
        $finish;

    end
endmodule