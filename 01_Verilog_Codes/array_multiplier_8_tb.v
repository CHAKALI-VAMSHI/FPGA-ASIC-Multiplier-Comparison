`include "array_multiplier_8.v"

module array_multiplier_8_tb;
reg [7:0]x,y;
reg clk,rst;
wire [15:0]mul_out;

array_multiplier dut(
    .x(x),
    .y(y),
    .clk(clk),
    .rst(rst),
    .mul_out(mul_out)
);
initial begin
    clk <= 1'b1;
    
end

always #5 clk = ~clk;

initial begin

    $dumpfile("array_multiplier_8.vcd");
    $dumpvars(0,array_multiplier_8_tb);

    rst = 1'b1; #10;
    rst = 1'b0;

    // Medium values
    x = 8'd10;  y = 8'd6;   #10;
    x = 8'd15;  y = 8'd9;   #10;
    x = 8'd20;  y = 8'd5;   #10;
    x = 8'd25;  y = 8'd8;   #10;
    x = 8'd30;  y = 8'd7;   #10;
    x = 8'd35;  y = 8'd10;  #10;
    x = 8'd40;  y = 8'd7;   #10;
    x = 8'd45;  y = 8'd9;   #10;

    // Higher values
    x = 8'd50;  y = 8'd50;  #10;
    x = 8'd60;  y = 8'd75;  #10;
    x = 8'd75;  y = 8'd80;  #10;
    x = 8'd90;  y = 8'd100; #10;
    x = 8'd100; y = 8'd100; #10;
    x = 8'd110; y = 8'd120; #10;
    x = 8'd120; y = 8'd130; #10;
    x = 8'd125; y = 8'd125; #10;

    // Maximum range tests
    x = 8'd200; y = 8'd200; #10;
    x = 8'd200; y = 8'd255; #10;
    x = 8'd220; y = 8'd220; #10;
    x = 8'd225; y = 8'd240; #10;
    x = 8'd240; y = 8'd250; #10;
    x = 8'd250; y = 8'd250; #10;
    x = 8'd250; y = 8'd255; #10;
    x = 8'd255; y = 8'd255; #10;

    #50;
    $finish;

end

initial begin

    $monitor($time,
             " the value of x = %d , y = %d , mul_out = %d ",
             x,y,mul_out);

end

endmodule