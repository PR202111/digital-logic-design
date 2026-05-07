module B240318CS_UTKARSH_4(
	input [1:0] mode,
	input [3:0] p,
	input clk,rst,en,
	output [3:0]out
	);
	
	reg [3:0] r;
	
	assign out = r;
	always@(posedge clk or negedge rst)
	begin
		if(!rst) r<=4'b0000;
		else if(en)
			case(mode)
				2'b00: //hold
					r<=r;
				2'b01: //shift left
						r <= {r[2:0],1'b0};
				2'b10: //shoft right
					r <= {1'b0,r[3:1]};
				2'b11: // pin
					r<= p;
			endcase
	end
endmodule
	
						