module ques5_tb;
    reg [7:0] in;
    wire [2:0] out;
    integer i;

    four_bit_comparator uut(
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