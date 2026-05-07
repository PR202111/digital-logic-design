module B240272CS_PRASHANT_4 (
    input clk,
    input rst_n,
    input en,
    input [1:0] mode,
    input [3:0] parallel_in,
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            q <= 4'b0000;
        else if (en) begin
            case(mode)
                2'b00: q <= q;
                2'b01: q <= {q[2:0],1'b0};
                2'b10: q <= {1'b0,q[3:1]};
                2'b11: q <= parallel_in;

                default: q <= q;

            endcase
        end
        
    end
    
endmodule