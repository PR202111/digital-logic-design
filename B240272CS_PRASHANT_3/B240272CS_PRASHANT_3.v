module B240272CS_PRASHANT_3(
    input clk,load,
    input serial_in,
    input [3:0] parallel_in,
    output serial_siso,
    output [3:0] parallel_sipo,
    output [3:0] parallel_pipo,
    output serial_piso
);

    siso u_siso(serial_in, clk, serial_siso);
    sipo u_sipo(serial_in, clk, parallel_sipo);
    pipo u_pipo(parallel_in, clk, parallel_pipo);
    piso u_piso(parallel_in, clk, load,serial_piso);

endmodule



module siso(
    input serial_in, clk,
    output serial_out
);
    reg [3:0] shift_reg = 4'b0000;
	assign serial_out = shift_reg[3];
    always @(posedge clk) begin
        shift_reg <= {shift_reg[2:0], serial_in};
    end

endmodule


module sipo(
    input serial_in, clk,
    output [3:0] parallel_out
);
    reg [3:0] shift_reg = 4'b0000;

    always @(posedge clk) begin
        shift_reg <= {shift_reg[2:0], serial_in};
    end

    assign parallel_out = shift_reg;
endmodule


module pipo(
    input [3:0] parallel_in,
    input clk,
    output [3:0] parallel_out
);
    reg [3:0] shift_reg= 4'b0000;

    always @(posedge clk) begin
        shift_reg <= parallel_in;
    end

    assign parallel_out = shift_reg;
endmodule


module piso(
    input [3:0] parallel_in,
    input clk, load,
    output serial_out
);
    reg [3:0] shift_reg = 4'b0000;

    always @(posedge clk) begin
        if (load)
            shift_reg <= parallel_in;
        else
            shift_reg <= {shift_reg[2:0], 1'b0};

    end

    assign serial_out = shift_reg[3];
endmodule
