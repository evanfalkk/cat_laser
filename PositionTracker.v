`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/06/2026 09:32:21 PM
// Design Name: 
// Module Name: PositionTracker
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module PositionTracker(
    input clk,
    input servo_tick,
    input [3:0] clean_btn,
    input recenter,
    output reg [6:0] pan_position,
    output reg [6:0] tilt_position
    );

//servos start at cwnter, 50 
initial begin
    pan_position = 7'd50;
    tilt_position = 7'd50;
end

always @(posedge clk) begin
     if (servo_tick) begin
        
        if (recenter) begin // recenter upon recenter input
            pan_position <= 7'd50;
            tilt_position <= 7'd50;
        end
        else begin
        
        //pan control, btn[0] is left, btn[1] is right
        
        if (clean_btn[0] && !clean_btn[1]) begin // left or right only one at a time
                if (pan_position > 0)//stop at 0
                    pan_position <= pan_position - 1'b1; // left
            end

            else if (clean_btn[1] && !clean_btn[0]) begin
                if (pan_position < 100)
                    pan_position <= pan_position + 1'b1; // right
            end
        
        //titl control, btn[2] is up, btn[3] is down
        if (clean_btn[2] && !clean_btn[3]) begin
                if (tilt_position < 100)
                    tilt_position <= tilt_position + 1'b1; // up
            end

            else if (clean_btn[3] && !clean_btn[2]) begin
                if (tilt_position > 0)
                    tilt_position <= tilt_position - 1'b1; // down
            end

        end
    end
end
        

endmodule
