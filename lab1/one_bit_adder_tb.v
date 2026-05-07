`timescale 1ns/1ps

module one_bit_adder_tb;
    reg a,b;
    wire sum,carry;

    one_bit_adder uut(
        .a(a),
        .b(b),
        .carry(carry),
        .sum(sum)
    );

    initial begin
        $display("A B | Sum Carry");
        $display("---------------");
        a=0;b=0;#10;
        $display("%b %b | %b %b",a,b,sum,carry);
        
        a=0;b=1;#10;
        $display("%b %b | %b %b",a,b,sum,carry);

        a=1;b=0;#10;
        $display("%b %b | %b %b",a,b,sum,carry);

        a=1;b=1;#10;
        $display("%b %b | %b %b",a,b,sum,carry);
        $finish;

    end
endmodule