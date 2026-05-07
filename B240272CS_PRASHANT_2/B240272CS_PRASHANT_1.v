module B240272CS_PRASHANT_1 (
    input [2:0] bin,
    output reg [3:0] out
);
    always @(*) begin
        out[3] = bin[2] & (bin[1] | bin[0]);
        out[2] = (~bin[0] & (bin[2] ^ bin[1])) | (~bin[2] & bin[0]);
        out[1] = ~(bin[1] ^ bin[0]);
        out[0] = ~bin[0]; 
    end
    
endmodule