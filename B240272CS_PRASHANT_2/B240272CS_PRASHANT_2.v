module B240272CS_PRASHANT_2 (
    input [3:0] d,
    input [1:0] sel,
    output reg y
);

always @(*) begin
    if (sel == 2'b00) begin
        y = d[0];
    end
    else if(sel == 2'b01) begin
        y = d[1];
    end
    else if(sel == 2'b10) begin
        y = d[2];
    end
    else if(sel == 2'b11) begin
        y = d[3];
    end
    else begin
        y = 1'b0;
    end
end
    
endmodule