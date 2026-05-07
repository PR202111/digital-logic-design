`timescale 1ns/1ps

module two_bit_parity_tb;
    reg [1:0] a;
    reg [1:0] b;
    wire even,odd;
    integer i,j;

    two_bit_parity uut(
        .a(a),
        .b(b),
        .even(even),
        .odd(odd)
    );

    initial begin
        $display("A B | Even Odd");
        $display("--------------");
        for(i=0;i<4;i=i+1)begin
            for(j=0;j<4;j=j+1)begin
                a=i;
                b=j;
                #10;
                $display("%b %b | %b %b",a,b,even,odd);
            end
        end
        $finish;

    end
endmodule