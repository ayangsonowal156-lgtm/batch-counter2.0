`timescale 1ns / 1ps

module updown_cnt #(
    parameter WIDTH = 4,                 // 4-bit counter (0 to 15), maps nicely to 4 LEDs
    parameter CLK_DIV_MAX = 25_000_000   // Divides 100MHz down to ~4Hz (0.25s per count)
)(
    input wire clk,                      // Onboard 100MHz clock (Pin E3 on Nexys A7)
    input wire reset,                    // Reset button (Active High)
    input wire up_down,                  // 1 = Up, 0 = Down (Slide switch)
    output reg [WIDTH-1:0] count         // Output count (Connect to LEDs)
);

    // Clock divider register
    reg [25:0] clk_div_reg = 0;
    wire count_en;

    // Simulation bypass: If CLK_DIV_MAX is set to 0 or 1, enable every clock cycle
    generate
        if (CLK_DIV_MAX <= 1) begin
            assign count_en = 1'b1;
        end else begin
            assign count_en = (clk_div_reg == (CLK_DIV_MAX - 1));
            
            // Clock divider logic
            always @(posedge clk or posedge reset) begin
                if (reset) begin
                    clk_div_reg <= 0;
                end else if (count_en) begin
                    clk_div_reg <= 0;
                end else begin
                    clk_div_reg <= clk_div_reg + 1;
                end
            end
        end
    endgenerate

    // Counter logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count <= 0;
        end else if (count_en) begin
            if (up_down) begin
                count <= count + 1;      // Count Up
            end else begin
                count <= count - 1;      // Count Down
            end
        end
    end

endmodule