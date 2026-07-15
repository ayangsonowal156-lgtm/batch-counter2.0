`timescale 1ns / 1ps

module tb_up_down_counter;

    // Inputs
    reg clk;
    reg reset;
    reg up_down;

    // Outputs
    wire [3:0] count;

    // Instantiate the Unit Under Test (UUT)
    // Overriding CLK_DIV_MAX to 1 for fast simulation behavior
    up_down_counter #(
        .WIDTH(4),
        .CLK_DIV_MAX(1) 
    ) uut (
        .clk(clk),
        .reset(reset),
        .up_down(up_down),
        .count(count)
    );

    // Clock generation (100 MHz -> 10ns period)
    always begin
        #5 clk = ~clk;
    end

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 1;
        up_down = 1;

        // Hold reset state for 20 ns
        #20;
        reset = 0;
        
        // --- Test Counting Up ---
        $display("Testing Up Count...");
        #100; // Let it count up for 10 clock cycles
        
        // --- Test Counting Down ---
        $display("Testing Down Count...");
        up_down = 0; // Switch to counting down
        #100; // Let it count down for 10 clock cycles
        
        // --- Test Reset mid-count ---
        $display("Testing Reset...");
        reset = 1;
        #20;
        reset = 0;
        up_down = 1; // Back to counting up
        
        #50;
        
        // Finish simulation
        $display("Simulation finished successfully.");
        $finish;
    end
      
endmodule