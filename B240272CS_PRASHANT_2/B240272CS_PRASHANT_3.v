module B240272CS_PRASHANT_3 (
    input [7:0] data,
    input p,
    output reg pc
);

    always @(*) begin
        pc =  data[0]^data[1]^data[2]^data[3]^data[4]^data[5]^data[6]^data[7]^p;
    end
    
endmodule