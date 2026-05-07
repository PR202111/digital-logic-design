module ques5_tb;

	reg clk;
	wire [3:0] out_ring,out_john;

design_5 ug(clk,out_ring);
johnson ug1(clk,out_john);

initial clk = 0;
always #5 clk = ~clk;


initial begin
	#100 $stop;
end

initial begin
		$display("time\tring\tjohnson");
		$monitor("%0t\t%b\t%b",$time,out_ring,out_john);
end
endmodule

		