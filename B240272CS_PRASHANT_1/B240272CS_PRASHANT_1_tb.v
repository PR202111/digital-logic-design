module B240272CS_PRASHANT_1_tb;
    reg [3:0] a, b;   
    reg Cin;           
    wire [3:0] sum;    
    wire Cout;         
	integer i,j;
    
    B240272CS_PRASHANT_1 uut (
        .a(a),
        .b(b),
        .Cin(Cin),
        .sum(sum),
        .Cout(Cout)
    );

    initial begin
        $display("a    b  cin | sum   cout");
       for(i=0;i<16;i=i+1) begin
			for(j=0;j<16;j=j+1) begin
				a = i;
				b = j;
				Cin = 0;
				#10;
                $display("%d %d %b | %d %b",a,b,Cin,sum,Cout);
			end
		end
      $finish; 
    end

endmodule
