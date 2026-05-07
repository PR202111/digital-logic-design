module ques2_tb;
	reg [3:0] in;
	wire [3:0] out;
	integer i;
	
	four_bit_twos_complement uut(
		.in(in),
		.out(out)
	);
	
	initial begin 
		$display("Input | Output");
		for(i =0;i<16;i=i+1)begin
			in = i[3:0];
			#5;
			$display("%b  |%b",in,out);
		end
		$finish;
	end
endmodule
