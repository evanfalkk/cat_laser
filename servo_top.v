`timescale 1ns / 1ps
module servo_top(
    input        clk,
    input  [3:0] btn,
    output [1:0] servo,

    input sw //recenter switch
);
 
    wire [3:0]  clean_btn;
    wire [20:0] servo_count;
    wire        servo_tick;

    //current positions of each servo (0-100)
    wire [6:0] pan_position;
    wire [6:0] tilt_position;

    
    btn_inputs buttons (
        .clk         (clk),
        .btn         (btn),
        .clean_btn   (clean_btn)
    );
 
    Clockdivider frame (
        .clk         (clk),
        .servo_count (servo_count),
        .servo_tick  (servo_tick)
    );

     PositionTracker positions (
        .clk           (clk),
        .servo_tick    (servo_tick),
        .clean_btn     (clean_btn),
        .recenter      (sw),
        .pan_position  (pan_position),
        .tilt_position (tilt_position)
    );

    
    Servo_control servo0 (
        .clk         (clk),
        .position(pan_position),
        .servo_count (servo_count),
        .servo_out   (servo[0])
    );
 
    Servo_control servo1 (
        .clk         (clk),
        .servo_count (servo_count),
        .position(tilt_position),
        .servo_out   (servo[1])
    );
 
endmodule
