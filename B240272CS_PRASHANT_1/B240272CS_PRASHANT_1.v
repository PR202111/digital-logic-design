module full_adder(
	input a,
	input b,
	input Cin,
	output Cout,
	output sum
	);
	
	assign sum = a ^ b ^ Cin;
	assign Cout = (a & b) | (Cin & (a ^ b));

endmodule

module B240272CS_PRASHANT_1(
	input [3:0] a,
	input [3:0] b,
	input Cin,
	output [3:0] sum,
	output Cout
	);
	wire c1,c2,c3;
	full_adder fa0(a[0],b[0],Cin,c1,sum[0]);
	full_adder fa1(a[1],b[1],c1,c2,sum[1]);
	full_adder fa2(a[2],b[2],c2,c3,sum[2]);
	full_adder fa3(a[3],b[3],c3,Cout,sum[3]);

endmodule
	
	
	
	
	
	
	
	