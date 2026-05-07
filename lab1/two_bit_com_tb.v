`timescale 1ns/1ps

module two_bit_com_tb;
    reg [1:0] a;
    reg [1:0] b;
    wire a_gt_b,a_ls_b,a_eq_b;
    integer i,j;

    two_bit_com uut(
        .a(a),
        .b(b),
        .a_gt_b(a_gt_b),
        .a_ls_b(a_ls_b),
        .a_eq_b(a_eq_b)
    );

    initial begin
        $display("A B | A>B A=B A<B");
        $display("-----------------");
        for(i=0;i<4;i=i+1)begin
            for(j=0;j<4;j=j+1)begin
                a=i;
                b=j;
                #10;
                $display("%b %b | %b %b %b",a,b,a_gt_b,a_eq_b,a_ls_b);
            end
        end
        $finish;

    end
endmodule