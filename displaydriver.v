module displaydriver(
input clk,
    input [6:0] pan_position,
    input [6:0] tilt_position,

    output wire [6:0] seg,
    output reg [3:0] an
);

// BCD outputs
wire [19:0] pan_bcd;
wire [19:0] tilt_bcd;

reg [3:0] digit_value;
reg [15:0] refresh_counter = 0;

bin2bcd pan_convert (
    .bin ({9'b0, pan_position}),
    .bcd (pan_bcd)
);

bin2bcd tilt_convert (
    .bin ({9'b0, tilt_position}),
    .bcd (tilt_bcd)
);

always @(posedge clk) begin
    refresh_counter <= refresh_counter + 1'b1;
end

always @(*) begin

    an = 4'b1111;
    digit_value = 4'b0000;

    case (refresh_counter[15:14])

        // rightmost digit: tilt ones
        2'b00: begin
            an = 4'b1110;
            digit_value = tilt_bcd[3:0];
        end

        // second digit from right: tilt tens
        2'b01: begin
            an = 4'b1101;
            digit_value = tilt_bcd[7:4];
        end

        // third digit from right: pan ones
        2'b10: begin
            an = 4'b1011;
            digit_value = pan_bcd[3:0];
        end

        // leftmost digit: pan tens
        2'b11: begin
            an = 4'b0111;
            digit_value = pan_bcd[7:4];
        end

    endcase

end

bin2seg decoder (
    .I (digit_value),
    .Y (seg)
);
endmodule
