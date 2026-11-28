`timescale 1ns / 1ps
module servo_top(
    input        clk,
    input  [3:0] btn,
    output [1:0] servo,

    input sw, //recenter switch

    output [1:0] servo,
    output [6:0] seg,
    output [3:0] an
);
 
    wire [3:0]  clean_btn;
    wire [20:0] servo_count;
    wire        servo_tick;
    wire sync_sw;

    //current positions of each servo (0-100)
    wire [6:0] pan_position;
    wire [6:0] tilt_position;

    Synchronizer switch_sync ( 
        .clk(clk), 
        .async_in (sw), 
        .sync_out (sync_sw) 
    );

    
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
         .recenter      (sync_sw),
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

display_driver display (
        .clk           (clk),
        .pan_position  (pan_position),
        .tilt_position (tilt_position),
        .seg           (seg),
        .an            (an)
    );
    
endmodule
