`timescale 1ns / 1ps
module servo_top(
    input        clk,
    input  [3:0] btn,
    output [1:0] servo,

    input [11:0] sw, //recenter switch

    output [6:0] seg_cat,
    output [3:0] seg_an
);
 
    wire [3:0]  clean_btn;
    wire [20:0] servo_count;
    wire        servo_tick;
    wire sync_sw;

    //current positions of each servo (0-100)
    wire [6:0] pan_position;
    wire [6:0] tilt_position;

    wire [3:0] fsm_btn;
    wire fsm_recenter;
    
    Synchronizer switch_sync ( 
        .clk(clk), 
        .async_in (sw[0]), 
        .sync_out (sync_sw) 
    );

    
    btn_inputs buttons (
        .clk         (clk),
        .btn         (btn),
        .clean_btn   (clean_btn)
    );

    servo_fsm FSM (
        .clk(clk),

        .clean_btn(clean_btn),
        .recenter_switch(sync_sw),

        .pan_position(pan_position),
        .tilt_position(tilt_position),

        .fsm_btn(fsm_btn),
        .fsm_recenter(fsm_recenter)
    );
    
    Clockdivider frame (
        .clk         (clk),
        .servo_count (servo_count),
        .servo_tick  (servo_tick)
    );

     PositionTracker positions (
        .clk           (clk),
        .servo_tick    (servo_tick),
         .clean_btn     (fsm_btn),
         .recenter      (fsm_recenter),
        .pan_position  (pan_position),
        .tilt_position (tilt_position)
    );

    //pan
    Servo_control servo0 (
        .clk         (clk),
        .position(pan_position),
        .servo_count (servo_count),
        .servo_out   (servo[0])
    );
 //tilt
    Servo_control  #( .min_pw(50000)) servo1(
        .clk         (clk),
        .servo_count (servo_count),
        .position(tilt_position),
        .servo_out   (servo[1])
    );

displaydriver display (
        .clk           (clk),
        .pan_position  (pan_position),
        .tilt_position (tilt_position),
    .seg           (seg_cat),
    .an            (seg_an)
    );
    
