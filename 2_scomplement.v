// module 2_complemet (
//     input [7:0] a,
//     output [7:0] y
// );
//     assign y = ~a + 1'b1
    
// endmodule


// module add_2_bits (
//     input a,b,cin,
//     output sum,cout
// );
//     wire a_xor_b,a_and_b,a_xor_b_and_cin;
//     xor(a_xor_b,a,b);
//     and(a_and_b,a,b);
//     xor(sum,a_xor_b,cin);
//     and(a_xor_b_and_cin,a_xor_b,cin);
//     or(cout,a_and_b,a_xor_b_and_cin);
    
// endmodule
// module 2_complemet (
//     input [7:0] a,
//     output [7:0] y
// );
//     wire [7:0] not_a;
//     wire [8:0] carry;
//     assign carry[0] = 1'b1; 
// genvar i;
// generate
//     for (i = 0;i < 8 ;i= i+1 ) begin
//         not(not_a[i],a[i]);
//     end
// endgenerate
// generate
//     for (i = 0;i < 8 ;i = i+ 1 ) begin
//         add_2_bits mod_sum(not_a[i],carry[i],y[i],carry[i+1]);
//     end
// endgenerate
    
// endmodule

// module add_2_bits (
//     input a, b, cin,
//     output sum, cout
// );
//     wire a_xor_b, a_and_b, a_xor_b_and_cin;

//     xor (a_xor_b, a, b);
//     and (a_and_b, a, b);
//     xor (sum, a_xor_b, cin);
//     and (a_xor_b_and_cin, a_xor_b, cin);
//     or  (cout, a_and_b, a_xor_b_and_cin);
// endmodule

// module two_complement (
//     input  [7:0] a,
//     output [7:0] y
// );
//     wire [7:0] not_a;
//     wire [8:0] carry;

//     assign carry[0] = 1'b1;  // add +1

//     // invert all bits
//     genvar i;
//     generate
//         for (i = 0; i < 8; i = i + 1) begin
//             not (not_a[i], a[i]);
//         end
//     endgenerate

//     // ripple-carry adder: not_a + 1
//     generate
//         for (i = 0; i < 8; i = i + 1) begin
//             add_2_bits fa (
//                 .a   (not_a[i]),
//                 .b   (1'b0),        // only adding not_a and carry-in
//                 .cin (carry[i]),
//                 .sum (y[i]),
//                 .cout(carry[i+1])
//             );
//         end
//     endgenerate
// endmodule


module two_complement(
    input [7:0] a,
    output [7:0] y
    );
    wire [7:0] not_a;
    wire [8:0] carry;
    assign carry[0] = 1'b1;
    genvar i;
    generate
        for (i = 0;i< 8 ;i=i+ 1 ) begin
            not(not_a[i],a[i]);
        end
    endgenerate

    generate
        for(i=0;i<8;i=i+1) begin
            xor(y[i],not_a[i],carry[i]);
            and(carry[i+1],not_a[i],carry[i]);
        end
    endgenerate 

endmodule

