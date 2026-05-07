module B240272CS_PRASHANT_1_tb;
    reg [2:0] bin;
    wire [3:0] out;
    integer i;

    B240272CS_PRASHANT_1 uut(
        .bin(bin),
        .out(out)
    );

    initial begin
        for(i=0;i<8;i=i+1) begin
            bin = i;
            #10;
            $display("%b | %b",bin,out);
        end
        $finish;
    end
endmodule