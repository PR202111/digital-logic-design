module B240318CS_UTKARSH_3(
    input d_in, clk,
    output d_out
);
    siso u1(d_in, clk, d_out);
endmodule


module siso(
    input d_in, clk,
    output d_out
);
    reg [3:0] r;
	 assign d_out = r[3];
    always @(posedge clk) begin
        r <= {r[2:0], d_in};
    end

endmodule


module sipo(
    input d_in, clk,
    output [3:0] out
);
    reg [3:0] r;

    always @(posedge clk) begin
        r <= {r[2:0], d_in};
    end

    assign out = r;
endmodule


module pipo(
    input [3:0] in,
    input clk,
    output [3:0] out
);
    reg [3:0] r;

    always @(posedge clk) begin
        r <= in;
    end

    assign out = r;
endmodule


module piso(
    input [3:0] in,
    input clk, load,
    output out
);
    reg [3:0] r;

    always @(posedge clk) begin
        if (load)
            r <= in;
        else
            r <= {r[2:0], 1'b0};

    end

    assign out = r[3];
endmodule
