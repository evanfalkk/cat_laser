module servo_fsm(
    input clk,

    input [3:0] clean_btn,
    input recenter_switch,

    input [6:0] pan_position,
    input [6:0] tilt_position,

    output reg [3:0] fsm_btn,
    output reg fsm_recenter
    );
    
localparam READY    = 2'b00;
localparam MANUAL   = 2'b01;
localparam RECENTER = 2'b10;

reg [1:0] current_state;
reg [1:0] next_state;

//star fsm in READY
initial begin
    current_state = READY;
end

always @(posedge clk) begin
    current_state <= next_state;
end

//next state logic
always @(*) begin
    //stay in the current state
    next_state = current_state;
    
    case (current_state)
        READY: begin // ready
        
        // recenter has prio over manual movement
             if (recenter_switch)
                next_state = RECENTER;
                
             // any movement button activates manual mode
            else if (clean_btn != 4'b0000)
                next_state = MANUAL;
            else
                next_state = READY;

        end
     MANUAL: begin//manual
        
         if (recenter_switch)
                next_state = RECENTER;
         // return to READY when all buttons released
         else if (clean_btn == 4'b0000)
                next_state = READY;
         
          // stay in manual mode while buttons are held
          else
                next_state = MANUAL;

        end
        
        RECENTER: begin // recenter
        if ((pan_position == 7'd50) &&
                (tilt_position == 7'd50) &&
                !recenter_switch)

                next_state = READY;

            else
                next_state = RECENTER;

        end
        
        default: begin // edfault
            next_state = READY;
        end

    endcase

end

//outputs
always @(*) begin
    fsm_btn = 4'b0000;
    fsm_recenter = 1'b0;
    case (current_state)
    
         READY: begin //ready 
            fsm_btn = 4'b0000;
            fsm_recenter = 1'b0;
        end
        
        MANUAL: begin //manual
            fsm_btn = clean_btn;
            fsm_recenter = 1'b0;
        end
        
         RECENTER: begin // recenter
            fsm_btn = 4'b0000;
            fsm_recenter = 1'b1;
        end
        
         default: begin // default
            fsm_btn = 4'b0000;
            fsm_recenter = 1'b0;
        end
        
    endcase
end
    
endmodule
