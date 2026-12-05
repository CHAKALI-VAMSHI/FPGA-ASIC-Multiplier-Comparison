`include "bough_wooley_8.v"

module bough_wooley_8_tb;

reg [7:0]x,y;
reg clk,rst;
wire [15:0]z;
wire [15:0]mul_out;

baugh_wooley dut(
    .clk(clk),
    .rst(rst),
    .mul_out(mul_out),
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

    $dumpfile("boughy_wooley_8.vcd");
    $dumpvars(0,bough_wooley_8_tb);
    rst = 1'b1;
    #10;
    rst = 1'b0;
        x = 8'd0;    y = 8'd0;
    #10 x = 8'd0;    y = 8'd255;
    #10 x = 8'd1;    y = 8'd1;
    #10 x = 8'd1;    y = 8'd255;
    #10 x = 8'd2;    y = 8'd3;
    #10 x = 8'd3;    y = 8'd5;
    #10 x = 8'd5;    y = 8'd5;
    #10 x = 8'd7;    y = 8'd9;
    #10 x = 8'd10;   y = 8'd12;
    #10 x = 8'd12;   y = 8'd13;
    #10 x = 8'd15;   y = 8'd15;
    #10 x = 8'd20;   y = 8'd22;
    #10 x = 8'd25;   y = 8'd15;
    #10 x = 8'd50;   y = 8'd10;
    #10 x = 8'd100;  y = 8'd20;
    #10 x = 8'd127;  y = 8'd127;
    #10 x = 8'd128;  y = 8'd128;
    #10 x = 8'd200;  y = 8'd100;
    #10 x = 8'd255;  y = 8'd255;

    #10 $finish;
end

initial begin
    $monitor($time,
             " the value of x = %d , y = %d , z = %d ",
             x,y,z);

end

endmodule