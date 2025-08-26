`timescale 1ns / 1ps

module tb_top();

    reg clk;
    reg rst;
    reg [15:0] sw;
    wire [15:0] led;

    // Instantiate the top module
    top dut (
        .clk(clk),
        .rst(rst),
        .sw(sw),
        .led(led)
    );

    // Clock generation
    always #5 clk = ~clk;  // Generate a 100MHz clock (10 ns period)

    // Initial block to simulate inputs and reset
    initial begin
        // Initialize signals
        clk = 0;
        rst = 1; // Assert reset initially
        sw = 0;

        // Release reset
        #100;
        rst = 0;

        // Test Sequence 1: Correct switches (2, 6, and 9)
        #100;
        sw[2] = 1;
        sw[6] = 1;
        sw[9] = 1;
        //#300;  // Wait for state transitions and reactions
#1500000000;

        // Reset the switches
        #100;
        sw = 0;
       // #300;
       #1500000000;

        // Test Sequence 2: Incorrect switches (should cause failure)
        #100;
        sw[3] = 1;  // Incorrect switch
        //#300;
        #1500000000;

        // Reset simulation
        #100;
        rst = 1;  // Assert reset to restart the game
        sw = 0;
        #100;
        rst = 0;

        // Finish the simulation after some time
        #500;
        $finish;
    end

endmodule
