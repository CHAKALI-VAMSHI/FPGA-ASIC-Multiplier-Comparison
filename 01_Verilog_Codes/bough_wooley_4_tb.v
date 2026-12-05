`include "bough_wooley_4.v"
module bough_wooley_4_tb;
reg [3:0]x,y;
reg clk,rst;
wire [7:0]z;
wire [7:0]mul_out;
baugh_wooley dut(
    .mul_out(mul_out),
    .clk(clk),
    .rst(rst),
    .x(x),
    .y(y),
    .z(z)
);

initial begin
    clk = 1'b1;
    rst = 1'b0;
end

always #5 clk = ~clk;

initial begin

    $dumpfile("boughy_4.vcd");
    $dumpvars(0,bough_wooley_4_tb);
    rst = 1'b1;
    #10;
    rst = 1'b0;
    //     x = 4'd0;  y = 4'd0;
    // #10 x = 4'd0;  y = 4'd15;
    // #10 x = 4'd1;  y = 4'd1;
     x = 4'd1;  y = 4'd15;
    #10 x = 4'd2;  y = 4'd3;
    #10 x = 4'd3;  y = 4'd5;
    #10 x = 4'd5;  y = 4'd5;
    #10 x = 4'd7;  y = 4'd9;
    #10 x = 4'd10; y = 4'd12;
    #10 x = 4'd12; y = 4'd13;
    #10 x = 4'd15; y = 4'd15;

    #10 $finish;
end
initial begin
    $monitor($time," the value of x = %d , y = %d , z = %d ",x,y,z);
end
endmodule