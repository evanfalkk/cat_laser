`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer: Evan Freak
// 
// Create Date: 11/05/2026 09:11:01 AM
// Design Name: 
// Module Name: Servo_control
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
/////////////// CLOCK CYCLES/////////////////////////////////////
// Max pulse width 2ms 200_000
//Min pulse width 1ms 100_000
//Start pulse width 1.5ms 150_000
// Step = 1000
/////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
module Servo_control #( 
parameter max_pw = 200_000,
parameter min_pw = 100_000,
)(
input clk,
input [20:0] servo_count, // from clock divider
input [6:0] position,
output wire servo_out
);
    
wire [17:0] pulse_width;
assign pulse_width = min_pw + (position * 1_000);
//generate servo signals
assign servo_out = (servo_count < pulse_width);

    );
 
   
end
     assign servo_out = servo_pwm;
endmodule
