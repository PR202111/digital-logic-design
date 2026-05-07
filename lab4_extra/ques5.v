module ques5(
    input reset,
    input clk,
    input in,
    output reg detected
);
    // 00. - > idle ,01 -> 1 detected,10 -> 0 
    reg [1:0] curr_state,nxt_state;
    always @(posedge clk) begin
        if(reset) curr_state <= 2'b00;
        else curr_state <= nxt_state;
    end  

    always @(*) begin
        detected <= 0;
        case (curr_state)
            2'b00: begin
                if(in) nxt_state <= 2'b01;
                else nxt_state <= 2'b00;
            end
            2'b01: begin
                if(!in) begin
                    nxt_state <= 2'b10;
                    detected <= 1;
                end
                else begin
                    nxt_state <= 2'b01;

                end
            end
            2'b10: begin
                if(!in) nxt_state <= 2'b00;
                else nxt_state <= 2'b01;
            end
            default: nxt_state <= 2'b00;
        endcase
    end

endmodule
// module ques5(
//     input reset,
//     input clk,
//     input in,
//     output reg detected
// );
//     reg [1:0] curr_state, nxt_state;

//     // State encoding
//     localparam IDLE = 2'b00;
//     localparam SEQ_START = 2'b01;
//     localparam DETECTED = 2'b10;

//     // State register
//     always @(posedge clk) begin
//         if(reset) curr_state <= IDLE;
//         else curr_state <= nxt_state;
//     end  

//     // Next state logic
//     always @(*) begin
//         detected = 0;  // default
//         case (curr_state)
//             IDLE: begin
//                 if(in) nxt_state <= SEQ_START;
//                 else nxt_state <= IDLE;
//             end
//             SEQ_START: begin
//                 if(!in) begin
//                     nxt_state <= DETECTED;
//                     detected <= 1;
//                 end else begin
//                     nxt_state <= SEQ_START;  // <-- Correction added here
//                 end
//             end
//             DETECTED: begin
//                 if(in) nxt_state <= SEQ_START;
//                 else nxt_state <= IDLE;
//             end
//             default: nxt_state <= IDLE;
//         endcase
//     end

// endmodule
