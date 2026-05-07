module B240318CS_UTKARSH_3_tb;
    reg clk;
    reg d_in;
    reg [3:0] pin;
    reg load;

    wire out_siso;
    wire [3:0] out_sipo;
    wire [3:0] out_pipo;
    wire out_piso;

    siso u1(d_in, clk, out_siso);
    sipo u2(d_in, clk, out_sipo);
    pipo u3(pin, clk, out_pipo);
    piso u4(pin, clk, load, out_piso);

    initial clk = 0;
    always #5 clk = ~clk;

    integer i;

    initial begin
	 $display("SISO Test");
        for(i=0; i<8; i=i+1) begin
            d_in = i;
            #10 $display("Time=%0t | d_in=%b -> out_siso=%b", $time, d_in, out_siso);
        end
		  $display("\nSIPO Test");

        for(i=0; i<8; i=i+1) begin
            d_in = i;
            #10 $display("Time=%0t | d_in=%b -> out_sipo=%b", $time, d_in, out_sipo);
        end
		  $display("\nPIPO Test");
        for(i=0; i<16; i=i+1) begin
            pin = i;
            #10 $display("Time=%0t | pin=%b -> out_pipo=%b", $time, pin, out_pipo);
        end
		  $display("\nPISO Test");
        for(i=0; i<16; i=i+1) begin
            pin = i;
            load = 1; #10;
            load = 0; #10;
            $display("Time=%0t | pin=%b -> out_piso=%b", $time, pin, out_piso);
        end

        $stop;
    end
endmodule
