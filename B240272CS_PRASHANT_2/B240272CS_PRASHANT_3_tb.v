module B240272CS_PRASHANT_3_tb;
    reg [7:0] data;
    reg p;
    wire pc;
    integer i,j;

    B240272CS_PRASHANT_3 uut(
        .data(data),
        .p(p),
        .pc(pc)
    );

    initial begin
        for(i=0;i<2;i=i+1) begin
            for(j=0;j<256;j=j+1) begin
                data = j;
                p = i;
                #10;
                $display("%b %b | %b",data,p,pc);
            end
        end
        $finish;
    end
    
endmodule