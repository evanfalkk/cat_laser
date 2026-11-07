// Cleans and processes the btn inputs
module btn_inputs(
    input        clk,
    input  [3:0] btn,
    output [3:0] clean_btn,
   // output [3:0] press_pulse
);

    wire [3:0] sync_btn;
    genvar i; // one sync and one debounce per btn

    generate
        for (i = 0; i < 4; i = i + 1) begin : BTNS

            Synchronizer sync (
                .clk      (clk),
                .async_in (btn[i]),
                .sync_out (sync_btn[i])
            );

            Debounce debounce (
                .clk       (clk),
                .sync_in   (sync_btn[i]),
                .clean_out (clean_btn[i])
            );

        end
    endgenerate

endmodule
////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////
module Synchronizer(
    input      clk,
    input      async_in,
    output reg sync_out
);

    // First flip-flop receives the asynchronous button signal
    reg sync_ff1;

    always @(posedge clk) begin
        // First stage: samples the raw button input
        sync_ff1 <= async_in;

        // Second stage: samples the first stage
        sync_out <= sync_ff1;
    end

endmodule
///////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////
module Debounce #(
    parameter CLK_FREQ_HZ = 100_000_000, // 100 MHz clk
    parameter DEBOUNCE_MS = 10           // stable time required
)(
    input      clk,
    input      sync_in,                  // output of synchronizer
    output reg clean_out
);

    localparam integer MAX_COUNT = (CLK_FREQ_HZ / 1000) * DEBOUNCE_MS;

    reg [$clog2(MAX_COUNT+1)-1:0] count = 0;

    initial clean_out = 1'b0;

    always @(posedge clk) begin
        if (sync_in == clean_out) begin
            count <= 0;                  // input agrees with output, nothing to do
        end
        else begin
            if (count == MAX_COUNT - 1) begin
                clean_out <= sync_in;    // input held stable long enough, accept it
                count     <= 0;
            end
            else begin
                count <= count + 1'b1;   // still waiting
            end
        end
    end

endmodule


// Divider for the 20 ms servo frame
module Clockdivider(
    input             clk,
    output reg [20:0] servo_count,       // count for the 20 ms period
    output reg        servo_tick         // high for one clock cycle after counter rolls over
);

    // 20 ms * 100 MHz = 2,000,000 clock cycles
    always @(posedge clk) begin
        if (servo_count == 1999999) begin
            servo_count <= 0;
            servo_tick  <= 1'b1;
        end
        else begin
            servo_count <= servo_count + 1'b1;
            servo_tick  <= 1'b0;
        end
    end

endmodule


