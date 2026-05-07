`timescale 1ns/1ps
module two_bit_parity (
   input [1:0] a,
   input [1:0] b,
   output even,
   output odd
);
    wire xor1, xor2, xor3;

    xor (xor1, a[0], a[1]);
    xor (xor2, b[0], b[1]);
    xor (xor3, xor1, xor2);   
    xor (even, xor1, xor2);   

    
    not (odd, xor3);          
    
endmodule