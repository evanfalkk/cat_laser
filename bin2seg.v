module bin2seg(
input [3:0] I,
output reg [6:0] Y
);
//convert bianry inout to pattern
always @(I) begin
case(I)
//go through all of the numbers and letters
4'h0: Y <= 7'b1000000;
4'h1: Y <= 7'b1111001;
4'h2: Y <= 7'b0100100;
4'h3: Y <= 7'b0110000;
4'h4: Y <= 7'b0011001;
4'h5: Y <= 7'b0010010;
4'h6: Y <= 7'b0000010;
4'h7: Y <= 7'b1111000;
4'h8: Y <= 7'b0000000;
4'h9: Y <= 7'b0010000;
4'hA: Y <= 7'b0001000;
4'hB: Y <= 7'b0000011;//b must be lowercase to fit it
4'hC: Y <= 7'b1000110;
4'hD: Y <= 7'b0100001;//d must be lowercase to fit it
4'hE: Y <= 7'b0000110;
4'hF: Y <= 7'b0001110;
endcase
end
endmodule
