module sr_flip_flop (
    input clk,
    input set,
    input reset,
    output reg Q
);
    initial Q = 0;

    always @(negedge clk) begin
        if (set & reset)   Q <= 1'bx;  
        else if (set & ~reset)  Q <= 1'b1;   
        else if (~set & reset)  Q <= 1'b0;   
        else  Q <= Q;      
    end
endmodule

module jk_flip_flop(
    input clk,
    input J,
    input K,
    output reg Q
);
    initial Q = 0;

    always @(negedge clk) begin
        if (~J & ~K)      Q <= Q;     
        else if (~J & K)  Q <= 1'b0;  
        else if (J & ~K)  Q <= 1'b1;  
        else              Q <= ~Q;    
    end
endmodule

module sr_to_d_ff (
    input clk,
    input d,
    output Q
);
    wire s = d;
    wire r = ~d;
   sr_flip_flop sr(clk,s,r,Q);
    
endmodule

module jk_to_t_ff (
    input clk,
    input t,
    output Q
);
   
    jk_flip_flop jk(clk,t,t,Q);
    
endmodule

module B240272CS_PRASHANT_2 (
    input clk,d,t,
    output d_ff,t_ff
);
    sr_to_d_ff ff_01(clk,d,d_ff);
    jk_to_t_ff ff_02(clk,t,t_ff);
    
endmodule