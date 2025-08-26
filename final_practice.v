module led_game (
    input clk,
    input rst,
    input [15:0] sw,
    output reg [15:0] led
);

    // State encoding
    localparam WAIT = 0, FLASH = 1, CHECK = 2, SUCCESS = 3, FAIL = 4;
    reg [2:0] state = WAIT;
    reg [25:0] timer = 0; // Timer for delay
	
	reg [24:0] slow_clk_divider = 0;
	wire slow_clk;
	
	always @(posedge clk) 
	begin
    slow_clk_divider <= slow_clk_divider + 1;
	end
	assign slow_clk = slow_clk_divider[24]; // Approximately 1.5 Hz if clk is 100 MHz

    // Game logic
    always @(posedge slow_clk) begin
        if (~rst) 
			begin
		
            state <= WAIT;
            timer <= 0;
			led <= 16'b1111111111111111;
			end 
		else 
			begin
            case (state)
                WAIT: 
				begin
				
                    timer <= timer + 1;
                    if (timer > 3) begin // adjust this based on your clock frequency
                        state <= FLASH;
                        //timer <= 0;
						timer <= timer + 1;
                        led <= 16'b0000000000000000; // LEDs 2, 6, and 9 are on
                    end
                end
                FLASH: 
				begin
                    timer <= timer + 1;
                    if (timer >= 4) begin // adjust this based on your clock frequency
                        state <= CHECK;
                        timer <= 0;
						//timer <= timer + 1;
                        led <= 16'b0000000000000011;
                    end
                end
                CHECK: 
				begin
				led <= 16'b0000000000001100;
                    if (sw[2] && sw[6] && sw[9]) 
					begin
					
                        state <= SUCCESS;
						led <= 16'b0000000000111100;
                    end 
					else 
					begin
                        state <= FAIL;
						led <= 16'b0000000011111100;
                    end
                end
                SUCCESS: begin
                    //led <= 16'hFFFF; // Flash all LEDs twice
					led <= 16'b1100000000000000;
                    state <= WAIT;
                end
                FAIL: begin
				led <= 16'b0011000000000000;
                   // led <= 16'hFFFF; // All LEDs on forever
                end
            endcase
        end
    end

endmodule
