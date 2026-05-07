module B240318CS_UTKARSH_1(
	input a,b,clk,
	output srq,dq,jkq,tq
	);
	sr_flip_flop u1(a,b,clk,srq);
	d_flip_flop u2(a,clk,dq);
	jk_flip_flop u3(a,b,clk,jkq);
	t_flip_flop u4(a,clk,tq);
	
			
endmodule


module sr_flip_flop (
    input s, r, clk,
    output reg  q
);

    always @(posedge clk) begin
        if (s && !r)
            q <= 1'b1;  
        else if (!s && r)
            q <= 1'b0;  
        else if (s && r) q<=1'bx;
    end

endmodule

module d_flip_flop(
	input d,clk,
	output q
	);
	wire p = ~d;
	sr_flip_flop ug(d,p,clk,q);
endmodule

module jk_flip_flop(
	input j,k,clk,
	output reg q
	);
	
	always@(posedge clk)
	begin
		if(j && k) q <= ~q;
		else if (j && !k) q <= j;
		else if (!j && k) q<= j;
	end
endmodule

module t_flip_flop(
	input t,clk,
	output q
	);
	jk_flip_flop ug1(t,t,clk,q);
endmodule
