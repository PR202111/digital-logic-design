`timescale 1ns/1ps
module one_bit_sub (
   input a,
   input b,
   output diff,
   output b_out
);
    wire not_a;
    xor(diff,a,b);
    not(not_a,a);
    and(b_out,not_a,b);
    
endmodule