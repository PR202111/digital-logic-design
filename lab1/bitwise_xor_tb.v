`timescale 1ns/1ps

module bitwise_xor_tb;
    reg [1:0] a;
    reg [1:0] b;
    wire [1:0] res;
    integer i,j;

    bitwise_xor uut(
        .a(a),
        .b(b),
        .res(res)
    );

    initial begin
        $display("A B | Bitwise_xor");
        $display("-----------------");
        for(i=0;i<4;i=i+1)begin
            for(j=0;j<4;j=j+1)begin
                a=i;
                b=j;
                #10;
                $display("%b %b | %b",a,b,res);
            end
        end
        $finish;

    end
endmodule