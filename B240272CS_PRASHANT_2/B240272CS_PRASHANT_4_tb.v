module B240272CS_PRASHANT_4_tb;
    reg I;
    reg [1:0] sel;
    wire [3:0] y;
    integer i,j;

    B240272CS_PRASHANT_4 uut(
        .I(I),
        .sel(sel),
        .y(y)
    );

    initial begin
        for(i=0;i<2;i=i+1) begin
            for (j = 0;j < 4 ; j=j+1) begin
                I = i;
                sel = j;
                #10;
                $display("%b %b | %b",sel,I,y);
            end
        end
        $finish;
    end
endmodule