module B240272CS_PRASHANT_3(
    input [7:0] a,
    input [7:0] b,
    input [1:0] sel,
    output reg [7:0] result
);
    always @(*) begin
        if (sel == 2'b00)
            result = a + b;
        else if (sel == 2'b01)
            result = a - b;
        else if (sel == 2'b10)
            result = a ^ b;
        else if (sel == 2'b11)
            result = a << 1;
        else
            result = 8'b00000000;
    end
endmodule

