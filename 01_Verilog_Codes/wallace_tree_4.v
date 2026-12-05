module full_adder(
    input a_reg,
    input b_reg,
    input cin,
    output sum,
    output cout
);
assign sum = (a_reg^b_reg^cin);
assign cout = ((a_reg&b_reg) | (b_reg&cin) | (cin&a_reg));
endmodule

module half_adder(
    input x,
    input y,
    output sum_1,
    output cout_1
);
assign sum_1 = x^y;
assign cout_1 = x&y;
endmodule

module wallace_tree_multiplier(
    input [3:0]a,b,
    input clk,rst,
    output [7:0]mul_out,
    output reg [7:0]z
);

reg [3:0]a_reg,b_reg;
always @(posedge clk) begin
    if(rst) begin
        a_reg <= 4'd0;
        b_reg <= 4'd0;
    end
    else begin
        a_reg <= a;
        b_reg <= b;
    end
end

wire [3:0]pp0,pp1,pp2,pp3;

assign pp0[0] = a_reg[0]&b_reg[0];
assign pp0[1] = a_reg[0]&b_reg[1];
assign pp0[2] = a_reg[0]&b_reg[2];
assign pp0[3] = a_reg[0]&b_reg[3];

assign pp1[0] = a_reg[1]&b_reg[0];
assign pp1[1] = a_reg[1]&b_reg[1];
assign pp1[2] = a_reg[1]&b_reg[2];
assign pp1[3] = a_reg[1]&b_reg[3];

assign pp2[0] = a_reg[2]&b_reg[0];
assign pp2[1] = a_reg[2]&b_reg[1];
assign pp2[2] = a_reg[2]&b_reg[2];
assign pp2[3] = a_reg[2]&b_reg[3];

assign pp3[0] = a_reg[3]&b_reg[0];
assign pp3[1] = a_reg[3]&b_reg[1];
assign pp3[2] = a_reg[3]&b_reg[2];
assign pp3[3] = a_reg[3]&b_reg[3];

wire [5:0]s0;
wire [3:0]c0;

assign s0[0] = pp0[0];
half_adder h0(pp0[1],pp1[0],s0[1],c0[0]);
full_adder f0(pp0[2],pp1[1],pp2[0],s0[2],c0[1]);
full_adder f1(pp0[3],pp1[2],pp2[1],s0[3],c0[2]);
half_adder h1(pp1[3],pp2[2],s0[4],c0[3]);
assign s0[5] = pp2[3];

wire [6:0]s1;
wire [3:0]c1;
assign s1[0] = s0[0];
assign s1[1] = s0[1];
half_adder h2(s0[2],c0[0],s1[2],c1[0]);
full_adder f2(pp3[0],s0[3],c0[1],s1[3],c1[1]);
full_adder f3(pp3[1],s0[4],c0[2],s1[4],c1[2]);
full_adder f4(pp3[2],s0[5],c0[3],s1[5],c1[3]);
assign s1[6] = pp3[3];

// rca

wire [7:0]w1,c;

half_adder h3(s1[3],c1[0],w1[0],c[0]);
full_adder f5(s1[4],c1[1],c[0],w1[1],c[1]);
full_adder f6(s1[5],c1[2],c[1],w1[2],c[2]);
full_adder f7(s1[6],c1[3],c[2],w1[3],c[3]);

assign mul_out[0] = s1[0];
assign mul_out[1] = s1[1];
assign mul_out[2] = s1[2];
assign mul_out[3] = w1[0];
assign mul_out[4] = w1[1];
assign mul_out[5] = w1[2];
assign mul_out[6] = w1[3];
assign mul_out[7] = c[3];

always @(posedge clk) begin
    if(rst)
        z <= 8'd0;
    else
        z <= mul_out;  
end

endmodule