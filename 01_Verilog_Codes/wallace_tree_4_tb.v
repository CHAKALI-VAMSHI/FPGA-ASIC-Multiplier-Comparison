`include "wallace_tree_4.v"
module wallace_tree_4_tb;
reg [3:0]a,b;
reg clk,rst;
wire [7:0]mul_out;
wire [7:0]z;
wallace_tree_multiplier dut(
    .clk(clk),
    .rst(rst),
    .z(z),
    .a(a),
    .b(b),
    .mul_out(mul_out)
);

initial begin
    clk = 1'b1;
    rst = 1'b0;
end

always #5 clk = ~clk;

initial begin
    $dumpfile("wallace_tree_4.vcd");
    $dumpvars(0,wallace_tree_4_tb);

    rst = 1'b1;
    #10;
    rst = 1'b0;
    a = 4'd0;  b = 4'd0;  #10;   
    a = 4'd0;  b = 4'd15; #10;   
    a = 4'd15; b = 4'd0;  #10;   
    a = 4'd1;  b = 4'd1;  #10;   
    a = 4'd2;  b = 4'd3;  #10;   
    a = 4'd5;  b = 4'd7;  #10;  
    a = 4'd8;  b = 4'd8;  #10;   
    a = 4'd9;  b = 4'd6;  #10;  
    a = 4'd10; b = 4'd12; #10; 
    a = 4'd15; b = 4'd1;  #10;
    a = 4'd15; b = 4'd15; #10;   
    a = 4'd13; b = 4'd11; #10;
    #50;
    $finish;
end

initial begin
    $monitor($time," the value of a = %d , b= %d , mul_out = %d ",a,b,mul_out);
end
endmodule