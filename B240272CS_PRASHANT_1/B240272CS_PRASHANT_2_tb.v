module B240272CS_PRASHANT_2_tb;
	reg [3:0] in;
	wire [3:0] out;
	integer i;
	
	fB240272CS_PRASHANT_2 uut(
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
