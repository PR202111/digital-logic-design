module B240318CS_UTKARSH_5(
	input clk,
	output [3:0] out
	);
	
	reg [3:0] r;
	initial
	r = 4'b1000;
	
	assign out = r;
	
	always@(posedge clk)
		r <= {r[0] , r[3:1]};
endmodule

module johnson(
	input clk,
	output [3:0] out
	);
	
	reg [3:0] r;
	initial
	r = 4'b1000;
	
	assign out = r;
	
	always@(posedge clk)
		r <= {~r[0] , r[3:1]};
endmodule

module ring_shift_ff(
    input clk,
    input rst,
    output [3:0] out
);
    wire [3:0] q;

    dff u0(.clk(clk), .rst(rst), .d(q[3]), .q(q[0]));
    dff u1(.clk(clk), .rst(rst), .d(q[0]), .q(q[1]));
    dff u2(.clk(clk), .rst(rst), .d(q[1]), .q(q[2]));
    dff u3(.clk(clk), .rst(rst), .d(q[2]), .q(q[3]));

    assign out = q;

endmodule

module dff(
    input clk,
    input rst,
    input d,
    output reg q
);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

