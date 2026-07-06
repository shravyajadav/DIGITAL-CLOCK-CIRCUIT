//======================================================
// digital_clock.v
// Complete Digital Clock Design (24-hour format)
//======================================================

`timescale 1ns/1ps

module seven_segment(
    input  [3:0] digit,
    output reg [6:0] seg
);
    always @(*) begin
        case(digit)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end
endmodule

module clock_divider #(parameter DIV = 10)(
    input clk,
    input reset,
    output reg clk_out
);
    integer count;
    always @(posedge clk or posedge reset) begin
        if(reset) begin
            count<=0; clk_out<=0;
        end else begin
            if(count==DIV/2-1) begin
                clk_out<=~clk_out; count<=0;
            end else count<=count+1;
        end
    end
endmodule

module second_counter(input clk,input reset,output reg [5:0] sec,output reg carry);
always @(posedge clk or posedge reset) begin
if(reset) begin sec<=0; carry<=0; end
else if(sec==59) begin sec<=0; carry<=1; end
else begin sec<=sec+1; carry<=0; end
end
endmodule

module minute_counter(input clk,input reset,input carry_in,output reg [5:0] min,output reg carry);
always @(posedge clk or posedge reset) begin
if(reset) begin min<=0; carry<=0; end
else if(carry_in) begin
 if(min==59) begin min<=0; carry<=1; end
 else begin min<=min+1; carry<=0; end
end
end
endmodule

module hour_counter(input clk,input reset,input carry_in,output reg [4:0] hour);
always @(posedge clk or posedge reset) begin
if(reset) hour<=0;
else if(carry_in) begin
 if(hour==23) hour<=0;
 else hour<=hour+1;
end
end
endmodule

module digital_clock(
input clk,input reset,
output [6:0] seg_sec_ones,seg_sec_tens,
output [6:0] seg_min_ones,seg_min_tens,
output [6:0] seg_hour_ones,seg_hour_tens);

wire clk_1hz;
wire [5:0] sec,min;
wire [4:0] hour;
wire carry_sec,carry_min;

clock_divider #(10) div(.clk(clk),.reset(reset),.clk_out(clk_1hz));
second_counter sc(.clk(clk_1hz),.reset(reset),.sec(sec),.carry(carry_sec));
minute_counter mc(.clk(clk_1hz),.reset(reset),.carry_in(carry_sec),.min(min),.carry(carry_min));
hour_counter hc(.clk(clk_1hz),.reset(reset),.carry_in(carry_min),.hour(hour));

seven_segment s0(.digit(sec % 10),.seg(seg_sec_ones));
seven_segment s1(.digit(sec / 10),.seg(seg_sec_tens));
seven_segment m0(.digit(min % 10),.seg(seg_min_ones));
seven_segment m1(.digit(min / 10),.seg(seg_min_tens));
seven_segment h0(.digit(hour % 10),.seg(seg_hour_ones));
seven_segment h1(.digit(hour / 10),.seg(seg_hour_tens));
endmodule
