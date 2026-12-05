`include "wallace_tree_8.v"
module wallace_tree_8_tb;
reg [7:0]a,b;
reg clk,rst;
wire [15:0]mul_out;
wire [15:0]z;
wallece_tree_multiplier dut(.z(z),.clk(clk),.rst(rst),.a(a),.b(b),.mul_out(mul_out));

initial begin
    clk = 1'b1;
    rst = 1'b0;
end

always #5 clk = ~clk;

initial begin

    $dumpfile("wallace_tree_8.vcd");
    $dumpvars(0,wallace_tree_8_tb);

    rst = 1'b1;
    #10;
    rst = 1'b0;
    a = 8'd15;   b = 8'd15;
    #10 a = 8'd20;   b = 8'd22;
    #10 a = 8'd15;   b = 8'd12;
    #10 a = 8'd0;    b = 8'd0;
    #10 a = 8'd0;    b = 8'd25;
    #10 a = 8'd1;    b = 8'd1;
    #10 a = 8'd1;    b = 8'd255;
    #10 a = 8'd2;    b = 8'd8;
    #10 a = 8'd3;    b = 8'd7;
    #10 a = 8'd5;    b = 8'd13;
    #10 a = 8'd10;   b = 8'd10;
    #10 a = 8'd16;   b = 8'd16;
    #10 a = 8'd31;   b = 8'd8;
    #10 a = 8'd32;   b = 8'd32;
    #10 a = 8'd50;   b = 8'd10;
    #10 a = 8'd64;   b = 8'd4;
    #10 a = 8'd100;  b = 8'd2;
    #10 a = 8'd100;  b = 8'd100;
    #10 a = 8'd127;  b = 8'd2;
    #10 a = 8'd128;  b = 8'd2;
    #10 a = 8'd128;  b = 8'd128;
    #10 a = 8'd200;  b = 8'd3;
    #10 a = 8'd200;  b = 8'd100;
    #10 a = 8'd250;  b = 8'd4;
    #10 a = 8'd255;  b = 8'd255;

    #30;
    $finish;

end
initial
$monitor(" the value of a = %d , b = %d ,mul_out = %d ",a,b,z);
endmodule