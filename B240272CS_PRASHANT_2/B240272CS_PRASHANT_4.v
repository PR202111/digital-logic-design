module B240272CS_PRASHANT_4 (
    input I,
    input [1:0] sel,
    output reg [3:0] y
);
 
always @(*) begin
    y = 4'b0000;
    if(sel == 2'b00) begin
        y[0] = I;
    end
    else if(sel == 2'b01) begin
        y[1] = I;
    end
    else if(sel == 2'b10) begin
        y[2] = I;
    end
    else if(sel == 2'b11) begin
        y[3] = I;
    end
    else begin
        y = 4'b0000;
    end
end
    
endmodule