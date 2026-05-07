module bitwise_xor (
   input [1:0] a,
   input [1:0] b,
   output [1:0] res
   
);
    xor(res[0],a[0],b[0]);
    xor(res[1],a[1],b[1]);
    
endmodule