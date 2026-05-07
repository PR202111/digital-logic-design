module B240318CS_UTKARSH_4_tb;
    reg [3:0] pin;
    reg clk, rst, en;
    reg [1:0] mode;
    wire [3:0] out;

    B240318CS_UTKARSH_4 ug(mode, pin, clk, rst, en, out);

    initial clk = 0;
    always #5 clk = ~clk;

    integer i;

    initial begin
        rst = 0;
        en = 1;
        mode = 2'b11;
        pin = 4'b0000;
        #10 rst = 1;

        for (i = 0; i < 16; i = i + 1) begin
            pin = i;
            #10;
        end

        // Hold
        mode = 2'b00;
        #20;

        // Shift left
        mode = 2'b01;
        #40;

        // Parallel load
        mode = 2'b11;
        pin = 4'b1011;
        #10;

        // Shift right
        mode = 2'b10;
        #40;
		  
		  en = 0;
		  // Parallel load
        mode = 2'b11;
        pin = 4'b1011;
        #10;

        $stop;
    end

    initial begin
        $display("Time\tclk\trst\ten\tmode\tpin\tout");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, rst, en, mode, pin, out);
    end
endmodule
