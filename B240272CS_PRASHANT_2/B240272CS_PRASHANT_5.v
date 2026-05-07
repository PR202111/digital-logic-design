module B240272CS_PRASHANT_5 (
    input [2:0] in,
    output reg [7:0] out
);
    always @(*) begin
        out = 8'b00000000;
        if (in == 3'b000) begin
            out[0] = 1;
        end
        else if(in == 3'b001) begin
            out[1] = 1;
        end
        else if(in == 3'b010) begin
            out[2] = 1;
        end
        else if(in == 3'b011) begin
            out[3] = 1;
        end
        else if(in == 3'b100) begin
            out[4] = 1;
        end
        else if(in == 3'b101) begin
            out[5] = 1;
        end
        else if(in == 3'b110) begin
            out[6] = 1;
        end
        else if(in == 3'b111) begin
            out[7] = 1;
        end
       
    end
    
endmodule