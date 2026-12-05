`include "array_multiplier.v"
module array_multiplier_tb;
reg [3:0]x,y;
reg clk,rst;
wire [7:0]mul_out;
array_multiplier dut(
    .x(x),
    .y(y),
    .clk(clk),
    .rst(rst),
    .mul_out(mul_out)
);
initial begin
    clk = 1'b1;
    rst = 1'b0;
end

always #5 clk = ~clk;

initial begin
    $dumpfile("array_multiplier.vcd");
    $dumpvars(0,array_multiplier_tb);

    rst = 1'b1;
    #10;
    rst = 1'b0;

    // // Zero cases
    // x = 4'd0;  y = 4'd0;  #10;
    // x = 4'd0;  y = 4'd1;  #10;
    // x = 4'd0;  y = 4'd5;  #10;
    // x = 4'd0;  y = 4'd10; #10;
    // x = 4'd0;  y = 4'd15; #10;

    // // Multiplication by 1
    // x = 4'd1;  y = 4'd0;  #10;
    // x = 4'd1;  y = 4'd1;  #10;
    // x = 4'd1;  y = 4'd2;  #10;
    // x = 4'd1;  y = 4'd7;  #10;
    // x = 4'd1;  y = 4'd15; #10;

    // Small numbers
    x = 4'd2;  y = 4'd2;  #10;
    x = 4'd2;  y = 4'd5;  #10;
    x = 4'd2;  y = 4'd9;  #10;
    x = 4'd3;  y = 4'd3;  #10;
    x = 4'd3;  y = 4'd7;  #10;
    x = 4'd3;  y = 4'd11; #10;

    // Medium values
    x = 4'd4;  y = 4'd6;  #10;
    x = 4'd4;  y = 4'd9;  #10;
    x = 4'd5;  y = 4'd5;  #10;
    x = 4'd5;  y = 4'd8;  #10;
    x = 4'd6;  y = 4'd7;  #10;
    x = 4'd6;  y = 4'd10; #10;
    x = 4'd7;  y = 4'd7;  #10;
    x = 4'd7;  y = 4'd9;  #10;

    // Higher values
    x = 4'd8;  y = 4'd8;  #10;
    x = 4'd8;  y = 4'd11; #10;
    x = 4'd9;  y = 4'd9;  #10;
    x = 4'd9;  y = 4'd12; #10;
    x = 4'd10; y = 4'd10; #10;
    x = 4'd10; y = 4'd14; #10;
    x = 4'd11; y = 4'd11; #10;
    x = 4'd11; y = 4'd13; #10;

    // Maximum range tests
    x = 4'd12; y = 4'd12; #10;
    x = 4'd12; y = 4'd15; #10;
    x = 4'd13; y = 4'd13; #10;
    x = 4'd13; y = 4'd14; #10;
    x = 4'd13; y = 4'd15; #10;
    x = 4'd14; y = 4'd14; #10;
    x = 4'd14; y = 4'd15; #10;
    x = 4'd15; y = 4'd15; #10;

    $finish;
end

initial begin
    $monitor($time," the value of x = %d , y = %d , mul_out = %d ",x,y,mul_out);
end

endmodule