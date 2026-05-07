`timescale 1ns/1ps
module two_bit_com (
   input [1:0] a,
   input [1:0] b,
   output a_gt_b,
   output a_eq_b,
   output a_ls_b
);
    wire not_b1,not_b0,not_a1,not_a0;
    not(not_a0,a[0]);
    not(not_a1,a[1]);
    not(not_b0,b[0]);
    not(not_b1,b[1]);
    // writting term wise logic for each output
    //for a > b
    wire term1_gt,term2_gt,term3_gt;
    and(term1_gt,not_b1,a[1]);
    and(term2_gt,not_b1,a[0],not_b0);
    and(term3_gt,a[1],a[0],not_b0);
    or(a_gt_b,term1_gt,term2_gt,term3_gt);
    //for a < b
    wire term1_ls,term2_ls,term3_ls;
    and(term1_ls,not_a1,b[1]);
    and(term2_ls,not_a1,b[0],not_a0);
    and(term3_ls,b[1],b[0],not_a0);
    or(a_ls_b,term1_ls,term2_ls,term3_ls);
    //for a < b
    wire term1_eq,term2_eq,not_term1_eq,not_term2_eq;
    xor(term1_eq,a[1],b[1]);
    xor(term2_eq,a[0],b[0]);
    not(not_term1_eq,term1_eq);
    not(not_term2_eq,term2_eq);
    or(a_eq_b,not_term1_eq,not_term2_eq);

    
endmodule