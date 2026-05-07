module B240272CS_PRASHANT_5_tb;
    reg [7:0] in;
    wire [2:0] out;
    integer i;

    B240272CS_PRASHANT_5 uut(
        .in(in),
        .out(out)
    );

    initial begin

        for(i=0;i<8;i=i+1) begin
            in = 8'b00000001 << i;
            #5;
            $display("%b |%b",in,out);

        end
        $finish;
    end

endmodule