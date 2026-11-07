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
parameter start_pw = 150_000
)(
input clk,
input left,    //debounced debounced button
input right,    //debounced button
input [20:0] servo_count, // from clock divider
input servo_tick, // from clock divider
output servo_out

    );
  // 18 bits to hold up to 200_000
  reg [17:0] pulse_width = start_pw;
    
// left
always @(posedge clk) begin
  if (servo_tick) begin
    if(left && ~right)begin
       if(pulse_width >= min_pw +1000) 
        pulse_width<= pulse_width -1000; // increment
       else pulse_width <= min_pw; // dont go under min
    end
  end  
 
          
// right
    if(servo_tick) begin
        if(~left && right) begin
            if(pulse_width <= max_pw - 1000) 
            pulse_width <= pulse_width + 1000; // incrememnt
            else pulse_width <= max_pw;   // dont go over max
        end
    end
end

reg servo_pwm = 1'b0;

always @(posedge clk) begin
    if (servo_tick)
        servo_pwm <= 1'b1;                    // frame starts: go high
    else if (servo_count >= pulse_width)
        servo_pwm <= 1'b0;                    // time's up: go low

   
end
     assign servo_out = servo_pwm;
endmodule
