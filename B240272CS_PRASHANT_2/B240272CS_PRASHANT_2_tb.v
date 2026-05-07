module B240272CS_PRASHANT_2_tb;
    reg [3:0] d;
    reg [1:0] sel;
    wire y;
    integer i,j;

    B240272CS_PRASHANT_2 uut(
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        for (j = 0; j< 4 ;j =j+1 ) begin
            for (i = 0; i<16 ;i=i+1 ) begin
                d = i;
                sel = j;
                #10;
                $display("%b %b | %b",d,sel,y);
            end
        end
        $finish;
    end
endmodule
