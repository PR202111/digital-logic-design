module ques5_tb;
    reg [2:0] in;
    wire [7:0] out;
    integer i;

    circuit_5 uut(
        .in(in),
        .out(out)
    );

    initial begin
        for (i = 0;i < 8;i =i + 1) begin
            in = i;
            #10;
            $display("%b | %b",in,out);
        end
    end
endmodule