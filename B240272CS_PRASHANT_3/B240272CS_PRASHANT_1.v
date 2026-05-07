module sr_flip_flop (
    input clk,
    input set,
    input reset,
    output reg Q
);
    initial Q = 0;

    always @(posedge clk) begin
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

    always @(posedge clk) begin
        if (~J & ~K)      Q <= Q;     
        else if (~J & K)  Q <= 1'b0;  
        else if (J & ~K)  Q <= 1'b1;  
        else              Q <= ~Q;    
    end
endmodule

module d_flip_flop (
    input clk,
    input D,
    output reg Q
);
    initial Q = 0;

    always @(posedge clk) begin
        Q <= D;
    end
endmodule

module t_flip_flop (
    input clk,
    input T,
    output reg Q
);
    initial Q = 0;

    always @(posedge clk) begin
        if (T) Q <= ~Q;
        else   Q <= Q;
    end
endmodule
module B240272CS_PRASHANT_1 (
    input clk,
    input set,
    input reset,
    input J,
    input K,
    input d,
    input t,
    output wire sr_ff,
    output wire jk_ff,
    output wire d_ff,
    output wire t_ff
);

    sr_flip_flop ff_sr(clk, set, reset, sr_ff);
    jk_flip_flop ff_jk(clk, J, K, jk_ff);
    d_flip_flop  ff_d (clk, d, d_ff);
    t_flip_flop  ff_t (clk, t, t_ff);

endmodule

