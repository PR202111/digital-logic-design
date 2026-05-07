
module B240272CS_PRASHANT_3_tb;
    reg [7:0] a, b;
    wire [7:0] result;
    reg [1:0] sel;
    integer s, i, j;

    B240272CS_PRASHANT_3 uut (
        .a(a),
        .b(b),
        .sel(sel),
        .result(result)
    );

    initial begin
        $display("A B Sel | Result");
        for(s = 0; s < 4; s = s + 1) begin
            for(i = 0; i < 256; i = i + 1) begin  
                for(j = 0; j < 256; j = j + 1) begin  
                    sel = s;     
                    a = i;       
                    b = j;
                    #5; 
                    $display("%d %d %d | %d",a,b,sel,result);       
                             
                end
            end
        end
        $finish;
    end
endmodule
