`timescale 1ns / 1ps
module servo_top(
    input        clk,
    input  [3:0] btn,
    output [1:0] servo
);
 
    wire [3:0]  clean_btn;
    wire [20:0] servo_count;
    wire        servo_tick;
 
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
 
    Servo_control servo0 (
        .clk         (clk),
        .servo_tick  (servo_tick),
        .servo_count (servo_count),
        .left        (clean_btn[0]),
        .right       (clean_btn[1]),
        .servo_pwm   (servo[0])
    );
 
    Servo_control servo1 (
        .clk         (clk),
        .servo_tick  (servo_tick),
        .servo_count (servo_count),
        .left        (clean_btn[2]),
        .right       (clean_btn[3]),
        .servo_pwm   (servo[1])
    );
 
endmodule
