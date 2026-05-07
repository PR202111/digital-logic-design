module B240272CS_PRASHANT_4_tb;
	reg [3:0] in;
	wire valid;
	wire [1:0] out;
	integer j;
	
	B240272CS_PRASHANT_4 uut(
		.in(in),
		.out(out),
		.valid(valid)
		
	);
	
	initial begin
	  	for(j=0;j<16;j=j+1) begin
			in = j;
			#10;
			$display("%b %b %b",in,out,valid);
			
		end
	$finish;	
	end
endmodule
